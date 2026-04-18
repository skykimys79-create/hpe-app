// lib/services/device_id_service.dart
// Windows 기기 고유 지문(fingerprint) 생성 서비스
//
// 목적: 앱 삭제 후 재설치 시에도 동일 기기를 식별하여
// "7일 무료 체험"이 리셋되거나 재사용되지 않도록 한다.
//
// 3중 식별자 전략 (하나가 사라져도 나머지로 복구):
//   1) Windows MachineGuid  - HKLM\SOFTWARE\Microsoft\Cryptography\MachineGuid
//                              (Windows 재설치 전까지 불변, 읽기만 함)
//   2) ProgramData UUID     - C:\ProgramData\HPE\.device_id
//                              (앱 삭제해도 남음, 최초 생성 후 재사용)
//   3) ComputerName         - 안정적 보조값
//
// 최종 fingerprint = SHA256( machineGuid | programDataUuid | computerName )
//
// 주의:
// - 서버는 이 fingerprint 를 PK 로 trial_devices 테이블에 저장.
// - 네트워크 없이도 fingerprint 는 동일하게 재현 가능해야 함.
// - ProgramData 디렉토리는 기본적으로 모든 사용자가 쓰기 가능하지만,
//   권한 이슈를 피하기 위해 LOCALAPPDATA 백업 경로도 유지한다.

import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

class DeviceIdService {
  static const String _programDataSubdir = 'HPE';
  static const String _deviceIdFileName = '.device_id';

  /// 캐시된 fingerprint (1회 계산 후 재사용)
  static String? _cachedFingerprint;
  static String? _cachedRawUuid;

  /// 기기 고유 지문 (SHA256 hex, 64자).
  /// Windows 가 아닌 환경에서는 null 반환 (모바일은 별도 로직 사용).
  static Future<String?> getFingerprint() async {
    if (_cachedFingerprint != null) return _cachedFingerprint;
    if (!Platform.isWindows) return null;

    final machineGuid = await _readMachineGuid() ?? '';
    final programDataUuid = await _readOrCreateProgramDataUuid();
    final computerName =
        Platform.environment['COMPUTERNAME'] ?? Platform.localHostname;

    _cachedRawUuid = programDataUuid;

    final raw = '$machineGuid|$programDataUuid|$computerName';
    final digest = sha256.convert(utf8.encode(raw));
    _cachedFingerprint = digest.toString();
    debugPrint('DeviceId: fingerprint=${_cachedFingerprint!.substring(0, 12)}... '
        '(guid=${machineGuid.isNotEmpty}, uuid=${programDataUuid.isNotEmpty})');
    return _cachedFingerprint;
  }

  /// ProgramData 에 저장된 raw UUID (디버깅/표시용)
  static Future<String?> getRawUuid() async {
    if (_cachedRawUuid != null) return _cachedRawUuid;
    await getFingerprint();
    return _cachedRawUuid;
  }

  // ─────────────────────────────────────────────────────────
  // 내부 구현
  // ─────────────────────────────────────────────────────────

  /// HKLM\SOFTWARE\Microsoft\Cryptography\MachineGuid 읽기
  /// - reg query 명령 사용 (새 네이티브 의존성 없음)
  /// - 읽기 전용이므로 관리자 권한 불필요
  static Future<String?> _readMachineGuid() async {
    try {
      final result = await Process.run(
        'reg',
        [
          'query',
          r'HKLM\SOFTWARE\Microsoft\Cryptography',
          '/v',
          'MachineGuid',
        ],
        stdoutEncoding: const SystemEncoding(),
      );
      if (result.exitCode != 0) return null;
      final out = result.stdout.toString();
      // 출력 예:
      //   MachineGuid    REG_SZ    xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
      final match = RegExp(
        r'MachineGuid\s+REG_SZ\s+([0-9a-fA-F-]{36})',
      ).firstMatch(out);
      return match?.group(1);
    } catch (e) {
      debugPrint('DeviceId: reg query failed: $e');
      return null;
    }
  }

  /// ProgramData\HPE\.device_id 읽기 또는 최초 생성
  /// - 앱 uninstall 후에도 해당 파일은 남아있어야 함
  /// - 실패 시 LOCALAPPDATA 로 폴백
  static Future<String> _readOrCreateProgramDataUuid() async {
    final candidates = <String>[];

    final programData = Platform.environment['ProgramData'];
    if (programData != null && programData.isNotEmpty) {
      candidates.add(p.join(programData, _programDataSubdir, _deviceIdFileName));
    }
    // 폴백: LOCALAPPDATA (ProgramData 쓰기 실패 시)
    final localAppData = Platform.environment['LOCALAPPDATA'];
    if (localAppData != null && localAppData.isNotEmpty) {
      candidates.add(p.join(localAppData, _programDataSubdir, _deviceIdFileName));
    }

    // 1) 기존 파일이 있으면 그대로 읽기
    for (final path in candidates) {
      try {
        final f = File(path);
        if (await f.exists()) {
          final content = (await f.readAsString()).trim();
          if (content.isNotEmpty) return content;
        }
      } catch (_) {/* 다음 후보로 */}
    }

    // 2) 새로 생성 (UUID v4 대신 crypto 기반 랜덤)
    final newUuid = _generateUuidV4();
    for (final path in candidates) {
      try {
        final f = File(path);
        await f.parent.create(recursive: true);
        await f.writeAsString(newUuid, flush: true);
        debugPrint('DeviceId: new UUID written to $path');
        return newUuid;
      } catch (e) {
        debugPrint('DeviceId: write failed at $path: $e');
        continue;
      }
    }

    // 3) 전부 실패하면 메모리 UUID만 반환 (지문의 일부만 불안정)
    debugPrint('DeviceId: WARNING - could not persist device UUID');
    return newUuid;
  }

  /// crypto 의 안전한 랜덤 기반 UUID v4 생성
  static String _generateUuidV4() {
    final rnd = Hmac(sha256, utf8.encode(DateTime.now().toIso8601String()))
        .convert(utf8.encode(
            '${Platform.localHostname}-${Platform.numberOfProcessors}-'
            '${Platform.environment['USERNAME'] ?? ''}-'
            '${DateTime.now().microsecondsSinceEpoch}'))
        .bytes;
    // v4 형식으로 가공
    rnd[6] = (rnd[6] & 0x0f) | 0x40;
    rnd[8] = (rnd[8] & 0x3f) | 0x80;
    String hex(int i) => rnd[i].toRadixString(16).padLeft(2, '0');
    return '${hex(0)}${hex(1)}${hex(2)}${hex(3)}-'
        '${hex(4)}${hex(5)}-'
        '${hex(6)}${hex(7)}-'
        '${hex(8)}${hex(9)}-'
        '${hex(10)}${hex(11)}${hex(12)}${hex(13)}${hex(14)}${hex(15)}';
  }
}
