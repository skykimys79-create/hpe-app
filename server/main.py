# server/main.py
# HPE (Human Position Evaluation) - FastAPI + MediaPipe Pose Detection Server
# 이 서버는 PC(Windows/macOS) 데스크톱 앱에서 ML Kit 대신 사용됩니다.
# MediaPipe Tasks API 사용 (0.10.18+ 호환)
# MediaPipe의 33개 랜드마크 체계는 ML Kit과 100% 동일합니다.

import os
import sys
import tempfile
from pathlib import Path
from typing import Optional

import cv2
import mediapipe as mp
import numpy as np
from fastapi import FastAPI, File, Query, UploadFile
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse

app = FastAPI(
    title="HPE Pose Detection Server",
    description="MediaPipe 기반 포즈 감지 API - Flutter Desktop 연동용",
    version="1.0.0",
)

# CORS 설정 (Flutter Desktop에서 localhost 접근 허용)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# MediaPipe Tasks API 초기화
BaseOptions = mp.tasks.BaseOptions
PoseLandmarker = mp.tasks.vision.PoseLandmarker
PoseLandmarkerOptions = mp.tasks.vision.PoseLandmarkerOptions
VisionRunningMode = mp.tasks.vision.RunningMode

# 모델 경로 — PyInstaller 빌드와 개발 환경 모두 호환
if getattr(sys, 'frozen', False):
    # PyInstaller 번들 실행 시: sys._MEIPASS = _internal/ 디렉터리
    _BASE_DIR = Path(sys._MEIPASS)
else:
    _BASE_DIR = Path(__file__).parent

MODEL_PATH = str(_BASE_DIR / "pose_landmarker_heavy.task")

# 서버 시작 시 모델 파일 존재 확인
if not os.path.exists(MODEL_PATH):
    print(f"[ERROR] Model file not found: {MODEL_PATH}")
    print(f"[ERROR] Base dir: {_BASE_DIR}")
    print(f"[ERROR] Files in base dir: {list(_BASE_DIR.iterdir())[:20]}")
else:
    print(f"[OK] Model loaded from: {MODEL_PATH}")


def _create_landmarker(running_mode=VisionRunningMode.IMAGE):
    """PoseLandmarker 인스턴스를 생성합니다."""
    if not os.path.exists(MODEL_PATH):
        raise FileNotFoundError(f"Model file not found: {MODEL_PATH}")
    options = PoseLandmarkerOptions(
        base_options=BaseOptions(model_asset_path=MODEL_PATH),
        running_mode=running_mode,
        num_poses=1,
        min_pose_detection_confidence=0.5,
        min_pose_presence_confidence=0.5,
        min_tracking_confidence=0.5,
    )
    return PoseLandmarker.create_from_options(options)


def _extract_landmarks(image: np.ndarray) -> Optional[dict]:
    """이미지에서 MediaPipe Pose 랜드마크를 추출합니다.

    Args:
        image: BGR 형식의 OpenCV 이미지

    Returns:
        landmarks 리스트와 이미지 크기를 포함하는 dict, 또는 감지 실패 시 None
    """
    h, w = image.shape[:2]

    # BGR → RGB 변환 후 MediaPipe Image 생성
    rgb_image = cv2.cvtColor(image, cv2.COLOR_BGR2RGB)
    mp_image = mp.Image(image_format=mp.ImageFormat.SRGB, data=rgb_image)

    landmarker = _create_landmarker(VisionRunningMode.IMAGE)
    results = landmarker.detect(mp_image)
    landmarker.close()

    if not results.pose_landmarks or len(results.pose_landmarks) == 0:
        return None

    pose_landmarks = results.pose_landmarks[0]  # 첫 번째 사람
    landmarks = []
    for i, lm in enumerate(pose_landmarks):
        landmarks.append(
            {
                "id": i,
                "x": round(lm.x * w, 2),  # 정규화(0~1) → 픽셀 좌표
                "y": round(lm.y * h, 2),
                "z": round(lm.z, 6),
                "visibility": round(lm.visibility, 4),
            }
        )

    return {
        "landmarks": landmarks,
        "imageWidth": w,
        "imageHeight": h,
    }


@app.post("/detect-pose")
async def detect_pose(file: UploadFile = File(...)):
    """단일 이미지에서 33개 포즈 랜드마크를 감지합니다.

    - **file**: 이미지 파일 (JPEG, PNG 등)
    - **반환**: 33개 랜드마크의 픽셀 좌표(x, y), 깊이(z), 신뢰도(visibility)

    랜드마크 인덱스 (ML Kit과 동일):
        0: nose, 1-4: eyes, 5-8: ears, 9-10: mouth,
        11-12: shoulders, 13-14: elbows, 15-16: wrists,
        17-22: hands, 23-24: hips, 25-26: knees,
        27-28: ankles, 29-30: heels, 31-32: foot_index
    """
    try:
        contents = await file.read()
        nparr = np.frombuffer(contents, np.uint8)
        image = cv2.imdecode(nparr, cv2.IMREAD_COLOR)

        if image is None:
            return JSONResponse(
                status_code=400,
                content={"error": "Invalid image file", "landmarks": None},
            )

        result = _extract_landmarks(image)

        if result is None:
            h, w = image.shape[:2]
            return JSONResponse(
                content={
                    "landmarks": None,
                    "imageWidth": w,
                    "imageHeight": h,
                    "message": "No pose detected in the image",
                }
            )

        return JSONResponse(content=result)

    except Exception as e:
        return JSONResponse(
            status_code=500,
            content={"error": str(e), "landmarks": None},
        )


@app.post("/detect-pose-video")
async def detect_pose_video(
    file: UploadFile = File(...),
    fps: int = Query(default=5, ge=1, le=30, description="분석할 프레임 레이트"),
):
    """영상에서 일정 간격으로 프레임을 추출하여 각 프레임의 포즈를 감지합니다.

    - **file**: 비디오 파일 (MP4, AVI 등)
    - **fps**: 초당 분석할 프레임 수 (기본값: 5)
    - **반환**: 프레임별 랜드마크 리스트
    """
    temp_path = None
    try:
        # 비디오를 임시 파일로 저장
        suffix = os.path.splitext(file.filename or "video.mp4")[1]
        with tempfile.NamedTemporaryFile(delete=False, suffix=suffix) as tmp:
            contents = await file.read()
            tmp.write(contents)
            temp_path = tmp.name

        cap = cv2.VideoCapture(temp_path)
        if not cap.isOpened():
            return JSONResponse(
                status_code=400,
                content={"error": "Cannot open video file", "frames": []},
            )

        video_fps = cap.get(cv2.CAP_PROP_FPS)
        total_frames = int(cap.get(cv2.CAP_PROP_FRAME_COUNT))
        duration_ms = (total_frames / video_fps * 1000) if video_fps > 0 else 0

        # 프레임 간격 계산 (요청된 fps로 샘플링)
        frame_interval = max(1, int(video_fps / fps)) if video_fps > 0 else 1

        frames_result = []
        frame_index = 0
        analyzed_count = 0
        w, h = 0, 0

        # VIDEO 모드 landmarker 생성
        landmarker = _create_landmarker(VisionRunningMode.VIDEO)

        while cap.isOpened():
            ret, frame = cap.read()
            if not ret:
                break

            if frame_index % frame_interval == 0:
                h, w = frame.shape[:2]
                rgb_frame = cv2.cvtColor(frame, cv2.COLOR_BGR2RGB)
                mp_image = mp.Image(image_format=mp.ImageFormat.SRGB, data=rgb_frame)

                timestamp_ms = int(frame_index / video_fps * 1000) if video_fps > 0 else 0
                results = landmarker.detect_for_video(mp_image, timestamp_ms)

                if results.pose_landmarks and len(results.pose_landmarks) > 0:
                    pose_landmarks = results.pose_landmarks[0]
                    landmarks = []
                    for i, lm in enumerate(pose_landmarks):
                        landmarks.append(
                            {
                                "id": i,
                                "x": round(lm.x * w, 2),
                                "y": round(lm.y * h, 2),
                                "z": round(lm.z, 6),
                                "visibility": round(lm.visibility, 4),
                            }
                        )
                    frames_result.append(
                        {
                            "frameIndex": analyzed_count,
                            "timestampMs": timestamp_ms,
                            "landmarks": landmarks,
                        }
                    )
                else:
                    frames_result.append(
                        {
                            "frameIndex": analyzed_count,
                            "timestampMs": timestamp_ms,
                            "landmarks": None,
                        }
                    )
                analyzed_count += 1

            frame_index += 1

        landmarker.close()
        cap.release()

        return JSONResponse(
            content={
                "frames": frames_result,
                "videoFps": round(video_fps, 2),
                "totalFrames": total_frames,
                "analyzedFrames": analyzed_count,
                "durationMs": round(duration_ms),
                "imageWidth": w if frames_result else 0,
                "imageHeight": h if frames_result else 0,
            }
        )

    except Exception as e:
        return JSONResponse(
            status_code=500,
            content={"error": str(e), "frames": []},
        )
    finally:
        if temp_path and os.path.exists(temp_path):
            os.unlink(temp_path)


@app.get("/health")
async def health():
    """서버 상태를 확인합니다. Flutter 앱에서 주기적으로 호출합니다."""
    model_ok = os.path.exists(MODEL_PATH)
    return {
        "status": "ok" if model_ok else "degraded",
        "service": "HPE Pose Detection Server",
        "model_loaded": model_ok,
        "model_path": MODEL_PATH,
    }


if __name__ == "__main__":
    import argparse
    import uvicorn

    parser = argparse.ArgumentParser()
    parser.add_argument("--port", type=int, default=8001)
    parser.add_argument("--host", type=str, default="127.0.0.1")
    args = parser.parse_args()

    uvicorn.run(app, host=args.host, port=args.port)
