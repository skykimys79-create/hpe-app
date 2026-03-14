# -*- mode: python ; coding: utf-8 -*-
from PyInstaller.utils.hooks import collect_all

# mediapipe: collect_all = datas(__init__.py 포함) + binaries(libmediapipe.dll) + hiddenimports
# collect_data_files/collect_submodules 개별 사용 시 DLL이 binaries에 포함되지 않아
# "No module named 'mediapipe.tasks.c'" 에러 발생 → collect_all 필수
mp_datas, mp_binaries, mp_hiddenimports = collect_all('mediapipe')

a = Analysis(
    ['main.py'],
    pathex=[],
    binaries=mp_binaries,
    datas=[('pose_landmarker_heavy.task', '.')] + mp_datas,
    hiddenimports=[
        'uvicorn.logging', 'uvicorn.lifespan', 'uvicorn.lifespan.on',
        'uvicorn.lifespan.off', 'uvicorn.protocols', 'uvicorn.protocols.http',
        'uvicorn.protocols.http.auto', 'uvicorn.protocols.http.h11_impl',
        'uvicorn.protocols.http.httptools_impl', 'uvicorn.protocols.websockets',
        'uvicorn.protocols.websockets.auto', 'uvicorn.protocols.websockets.wsproto_impl',
        'uvicorn.protocols.websockets.websockets_impl', 'uvicorn.loops',
        'uvicorn.loops.auto', 'uvicorn.loops.asyncio',
        'mediapipe', 'cv2',
    ] + mp_hiddenimports,
    hookspath=[],
    hooksconfig={},
    runtime_hooks=['pyi_rth_mediapipe.py'],
    excludes=[],
    noarchive=False,
    optimize=0,
)
pyz = PYZ(a.pure)

exe = EXE(
    pyz,
    a.scripts,
    [],
    exclude_binaries=True,
    name='hpe-server',
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=True,
    console=True,
    disable_windowed_traceback=False,
    argv_emulation=False,
    target_arch=None,
    codesign_identity=None,
    entitlements_file=None,
)
coll = COLLECT(
    exe,
    a.binaries,
    a.datas,
    strip=False,
    upx=True,
    upx_exclude=[],
    name='hpe-server',
)
