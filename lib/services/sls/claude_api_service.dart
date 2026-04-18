// lib/services/sls/claude_api_service.dart
// Anthropic Claude Messages API 클라이언트 (SLS 분석 전용, 확장 가능).
//
// 보안 주의:
//  * Anthropic API 키는 **클라이언트 바이너리에 하드코딩 금지**. 추후 HPE 라이선스 서버에
//    /api/llm/sls-proxy 엔드포인트를 만들어 사용자 → 서버 → Anthropic 흐름으로 전환 예정.
//  * 현재 v1 은 **사용자가 설정 화면에서 직접 API 키를 입력** 하여 SharedPreferences 에
//    저장하는 방식. 앱 재배포 전에는 서버 프록시 모드로 전환해야 키 유출 리스크 제거.
//
// 섹션 7 "권장 API 호출 설정":
//  - model: claude-sonnet-4-6 (섹션 문서 기준; 실제 배포 시점엔 최신 모델로 갱신)
//  - max_tokens: 4096 (배치는 8192)
//  - temperature: 0.1 (임상 수치 해석의 재현성 확보)
//  - system: 섹션1 공통 시스템 프롬프트
//  - messages: [ { role: "user", content: 섹션3-A 분석요청 } ]

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

/// Claude API 키 / 프록시 URL 설정 보관소.
class ClaudeApiConfig {
  static const _kApiKey = 'sls_claude_api_key';
  static const _kProxyUrl = 'sls_claude_proxy_url';
  static const _kModel = 'sls_claude_model';

  /// A+C Hybrid 모드 기본 모델: Haiku (해석 전용, 저비용)
  /// 비용: Haiku ≈ $0.00025/call vs Sonnet ≈ $0.05/call (약 200배 차이)
  static const String defaultModel = 'claude-haiku-4-5';

  /// Full LLM 모드 (레거시, raw landmark → 전체 분석)용 Sonnet.
  static const String fullAnalysisModel = 'claude-sonnet-4-5-20250929';

  static Future<String?> getApiKey() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_kApiKey);
  }

  static Future<void> setApiKey(String? key) async {
    final prefs = await SharedPreferences.getInstance();
    if (key == null || key.isEmpty) {
      await prefs.remove(_kApiKey);
    } else {
      await prefs.setString(_kApiKey, key);
    }
  }

  /// 라이선스 서버 LLM 프록시 URL (설정 시 API 키 대신 이걸 사용).
  /// 예: https://hpe-app.up.railway.app/api/llm/sls-proxy
  static Future<String?> getProxyUrl() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_kProxyUrl);
  }

  static Future<void> setProxyUrl(String? url) async {
    final prefs = await SharedPreferences.getInstance();
    if (url == null || url.isEmpty) {
      await prefs.remove(_kProxyUrl);
    } else {
      await prefs.setString(_kProxyUrl, url);
    }
  }

  static Future<String> getModel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_kModel) ?? defaultModel;
  }

  static Future<void> setModel(String? model) async {
    final prefs = await SharedPreferences.getInstance();
    if (model == null || model.isEmpty) {
      await prefs.remove(_kModel);
    } else {
      await prefs.setString(_kModel, model);
    }
  }
}

/// 호출 결과 wrapper.
class ClaudeResponse {
  final String text; // assistant 의 첫 번째 텍스트 block
  final Map<String, dynamic>? parsedJson; // text 에서 JSON 추출 성공 시
  final int inputTokens;
  final int outputTokens;
  final String stopReason;

  const ClaudeResponse({
    required this.text,
    required this.parsedJson,
    required this.inputTokens,
    required this.outputTokens,
    required this.stopReason,
  });
}

/// Claude API 호출 실패시 던지는 예외.
class ClaudeApiException implements Exception {
  final String code; // "no_api_key" | "network" | "rate_limit" | "server" | "parse"
  final String message;
  ClaudeApiException(this.code, this.message);

  @override
  String toString() => 'ClaudeApiException($code): $message';
}

class ClaudeApiService {
  static const String _directEndpoint = 'https://api.anthropic.com/v1/messages';
  static const String _apiVersion = '2023-06-01';

  final http.Client _client;

  ClaudeApiService({http.Client? client})
      : _client = client ?? http.Client();

  /// A+C Hybrid: 사전 계산된 지표 → 해석 전용 요청.
  ///
  /// max_tokens 를 1024 로 줄여 Haiku 비용 최소화.
  Future<ClaudeResponse> sendInterpretationRequest({
    required String systemPrompt,
    required String userPrompt,
  }) =>
      sendSLSAnalysisRequest(
        systemPrompt: systemPrompt,
        userPrompt: userPrompt,
        maxTokens: 1024,
        temperature: 0.1,
      );

  /// SLS 분석 요청 전송.
  ///
  /// [systemPrompt] 섹션 1 시스템 프롬프트.
  /// [userPrompt] 섹션 3-A 분석 요청 프롬프트 (키포인트 JSON 포함).
  /// [maxTokens] 출력 토큰 한도 (기본 4096, 배치는 8192 권장).
  Future<ClaudeResponse> sendSLSAnalysisRequest({
    required String systemPrompt,
    required String userPrompt,
    int maxTokens = 4096,
    double temperature = 0.1,
  }) async {
    final model = await ClaudeApiConfig.getModel();
    final proxyUrl = await ClaudeApiConfig.getProxyUrl();
    final apiKey = await ClaudeApiConfig.getApiKey();

    if ((proxyUrl == null || proxyUrl.isEmpty) &&
        (apiKey == null || apiKey.isEmpty)) {
      throw ClaudeApiException(
        'no_api_key',
        'Claude API 키 또는 서버 프록시 URL 이 설정되지 않았습니다. 설정 화면에서 입력해주세요.',
      );
    }

    final body = <String, dynamic>{
      'model': model,
      'max_tokens': maxTokens,
      'temperature': temperature,
      'system': systemPrompt,
      'messages': [
        {
          'role': 'user',
          'content': [
            {'type': 'text', 'text': userPrompt},
          ],
        }
      ],
    };

    final useProxy = proxyUrl != null && proxyUrl.isNotEmpty;
    final endpoint = useProxy ? proxyUrl : _directEndpoint;

    final headers = <String, String>{
      'Content-Type': 'application/json',
    };
    if (!useProxy) {
      headers['x-api-key'] = apiKey!;
      headers['anthropic-version'] = _apiVersion;
    }

    http.Response res;
    try {
      res = await _client
          .post(Uri.parse(endpoint),
              headers: headers, body: jsonEncode(body))
          .timeout(const Duration(minutes: 2));
    } on SocketException catch (e) {
      throw ClaudeApiException('network', '네트워크 오류: $e');
    } on TimeoutException {
      throw ClaudeApiException('network', '요청 시간 초과 (2분)');
    } catch (e) {
      throw ClaudeApiException('network', '요청 중 오류: $e');
    }

    if (res.statusCode == 429) {
      throw ClaudeApiException('rate_limit',
          'Claude API 사용량 한도 초과 또는 요청이 너무 잦습니다. 잠시 후 다시 시도해주세요.');
    }
    if (res.statusCode >= 500) {
      throw ClaudeApiException(
          'server', 'Claude 서버 오류 (${res.statusCode}): ${_safeErrBody(res.body)}');
    }
    if (res.statusCode != 200) {
      throw ClaudeApiException(
          'server', 'Claude 응답 오류 (${res.statusCode}): ${_safeErrBody(res.body)}');
    }

    late final Map<String, dynamic> json;
    try {
      json = jsonDecode(res.body) as Map<String, dynamic>;
    } catch (e) {
      throw ClaudeApiException('parse', '응답 JSON 파싱 실패: $e');
    }

    // Anthropic Messages API 응답 형식:
    // { content: [ { type: "text", text: "..." } ], usage: { input_tokens, output_tokens }, stop_reason: "..." }
    final contentList = json['content'];
    String text = '';
    if (contentList is List) {
      for (final block in contentList) {
        if (block is Map && block['type'] == 'text') {
          text = (block['text'] ?? '').toString();
          if (text.isNotEmpty) break;
        }
      }
    }
    if (text.isEmpty) {
      debugPrint('[ClaudeApiService] Empty text in response: ${res.body}');
      throw ClaudeApiException('parse', 'Claude 응답에 텍스트가 없습니다.');
    }

    final usage = (json['usage'] as Map?) ?? const {};
    return ClaudeResponse(
      text: text,
      parsedJson: _extractJsonObject(text),
      inputTokens: (usage['input_tokens'] as num?)?.toInt() ?? 0,
      outputTokens: (usage['output_tokens'] as num?)?.toInt() ?? 0,
      stopReason: (json['stop_reason'] ?? '').toString(),
    );
  }

  /// LLM 이 종종 마크다운 펜스(```json … ```) 로 응답을 감싸므로
  /// 첫 번째 JSON 객체만 안전하게 추출.
  static Map<String, dynamic>? _extractJsonObject(String text) {
    String candidate = text.trim();

    // ```json … ``` 또는 ``` … ``` 펜스 제거
    final fenceMatch = RegExp(
      r'```(?:json)?\s*([\s\S]*?)\s*```',
      multiLine: true,
    ).firstMatch(candidate);
    if (fenceMatch != null) {
      candidate = fenceMatch.group(1) ?? candidate;
    }

    // 첫 { 부터 마지막 } 까지만 — 앞뒤 잡설 제거
    final firstBrace = candidate.indexOf('{');
    final lastBrace = candidate.lastIndexOf('}');
    if (firstBrace == -1 || lastBrace == -1 || lastBrace <= firstBrace) {
      return null;
    }
    candidate = candidate.substring(firstBrace, lastBrace + 1);

    try {
      final decoded = jsonDecode(candidate);
      if (decoded is Map<String, dynamic>) return decoded;
      return null;
    } catch (e) {
      debugPrint('[ClaudeApiService] JSON decode failed: $e');
      return null;
    }
  }

  static String _safeErrBody(String body) {
    if (body.isEmpty) return '(empty)';
    try {
      final j = jsonDecode(body);
      if (j is Map && j['error'] != null) {
        return j['error'].toString();
      }
    } catch (_) {}
    return body.length > 500 ? '${body.substring(0, 500)}...' : body;
  }

  void dispose() => _client.close();
}
