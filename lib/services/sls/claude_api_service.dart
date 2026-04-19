// lib/services/sls/claude_api_service.dart
//
// LLM API 클라이언트 — Claude(Anthropic) · Gemini(Google) · OpenAI 통합 지원.
//
// 지원 프로바이더:
//   - claude  : Anthropic Messages API  (claude-haiku-4-5 기본)
//   - gemini  : Google Generative Language API (gemini-flash-latest 기본)
//   - openai  : OpenAI Chat Completions API   (gpt-4o-mini 기본)
//
// 설정은 SharedPreferences에 로컬 저장.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

// ══════════════════════════════════════════════════════════════════════════════
//  LLM 프로바이더 enum
// ══════════════════════════════════════════════════════════════════════════════

enum LlmProvider { claude, gemini, openai }

// ══════════════════════════════════════════════════════════════════════════════
//  설정 보관소 (SharedPreferences)
// ══════════════════════════════════════════════════════════════════════════════

class ClaudeApiConfig {
  // ── SharedPreferences 키 ──────────────────────────────────────────────────
  static const _kApiKey      = 'sls_claude_api_key';
  static const _kProxyUrl    = 'sls_claude_proxy_url';
  static const _kModel       = 'sls_claude_model';
  static const _kProvider    = 'sls_llm_provider';       // 'claude'|'gemini'|'openai'
  static const _kGeminiKey   = 'sls_gemini_api_key';
  static const _kGeminiModel = 'sls_gemini_model';
  static const _kOpenAiKey   = 'sls_openai_api_key';
  static const _kOpenAiModel = 'sls_openai_model';

  // ── 기본값 ────────────────────────────────────────────────────────────────
  static const String defaultModel        = 'claude-haiku-4-5';
  static const String fullAnalysisModel   = 'claude-sonnet-4-5-20250929';
  static const String defaultGeminiModel  = 'gemini-flash-latest';
  static const String defaultOpenAiModel  = 'gpt-4o-mini';

  // ── HPE Pro 서버 프록시 (Railway) — Pro 구독자 전용 ──────────────────────
  static const String hpeProxyUrl =
      'https://hpe-app.up.railway.app/api/llm/ai-proxy';

  static Future<bool> isProxyAvailable(String? accessToken) async {
    if (accessToken == null || accessToken.isEmpty) return false;
    try {
      final res = await http.get(
        Uri.parse('${hpeProxyUrl.replaceAll('/ai-proxy', '')}/health'),
        headers: {'Authorization': 'Bearer $accessToken'},
      ).timeout(const Duration(seconds: 10));
      return res.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  // ── 프로바이더 ────────────────────────────────────────────────────────────
  static Future<LlmProvider> getProvider() async {
    final prefs = await SharedPreferences.getInstance();
    switch (prefs.getString(_kProvider)) {
      case 'gemini': return LlmProvider.gemini;
      case 'openai': return LlmProvider.openai;
      default:       return LlmProvider.claude;
    }
  }

  static Future<void> setProvider(LlmProvider p) async {
    final prefs = await SharedPreferences.getInstance();
    final v = switch (p) {
      LlmProvider.gemini => 'gemini',
      LlmProvider.openai => 'openai',
      LlmProvider.claude => 'claude',
    };
    await prefs.setString(_kProvider, v);
  }

  // ── Claude 설정 ───────────────────────────────────────────────────────────
  static Future<String?> getApiKey() async =>
      (await SharedPreferences.getInstance()).getString(_kApiKey);

  static Future<void> setApiKey(String? key) async {
    final prefs = await SharedPreferences.getInstance();
    if (key == null || key.isEmpty) { await prefs.remove(_kApiKey); }
    else { await prefs.setString(_kApiKey, key); }
  }

  static Future<String?> getProxyUrl() async =>
      (await SharedPreferences.getInstance()).getString(_kProxyUrl);

  static Future<void> setProxyUrl(String? url) async {
    final prefs = await SharedPreferences.getInstance();
    if (url == null || url.isEmpty) { await prefs.remove(_kProxyUrl); }
    else { await prefs.setString(_kProxyUrl, url); }
  }

  static Future<String> getModel() async =>
      (await SharedPreferences.getInstance()).getString(_kModel) ?? defaultModel;

  static Future<void> setModel(String? model) async {
    final prefs = await SharedPreferences.getInstance();
    if (model == null || model.isEmpty) { await prefs.remove(_kModel); }
    else { await prefs.setString(_kModel, model); }
  }

  // ── Gemini 설정 ───────────────────────────────────────────────────────────
  static Future<String?> getGeminiApiKey() async =>
      (await SharedPreferences.getInstance()).getString(_kGeminiKey);

  static Future<void> setGeminiApiKey(String? key) async {
    final prefs = await SharedPreferences.getInstance();
    if (key == null || key.isEmpty) { await prefs.remove(_kGeminiKey); }
    else { await prefs.setString(_kGeminiKey, key); }
  }

  static const _deprecatedGeminiModels = {
    'gemini-1.5-pro':                 'gemini-flash-latest',
    'gemini-1.0-pro':                 'gemini-flash-latest',
    'gemini-pro':                     'gemini-flash-latest',
    'gemini-2.0-flash':               'gemini-flash-latest',
    'gemini-2.5-flash-preview-04-17': 'gemini-flash-latest',
  };

  static Future<String> getGeminiModel() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString(_kGeminiModel);
    if (stored == null || stored.isEmpty) return defaultGeminiModel;
    final migrated = _deprecatedGeminiModels[stored];
    if (migrated != null) {
      await prefs.setString(_kGeminiModel, migrated);
      return migrated;
    }
    return stored;
  }

  static Future<void> setGeminiModel(String? model) async {
    final prefs = await SharedPreferences.getInstance();
    if (model == null || model.isEmpty) { await prefs.remove(_kGeminiModel); }
    else { await prefs.setString(_kGeminiModel, model); }
  }

  // ── OpenAI 설정 ───────────────────────────────────────────────────────────
  static Future<String?> getOpenAiApiKey() async =>
      (await SharedPreferences.getInstance()).getString(_kOpenAiKey);

  static Future<void> setOpenAiApiKey(String? key) async {
    final prefs = await SharedPreferences.getInstance();
    if (key == null || key.isEmpty) { await prefs.remove(_kOpenAiKey); }
    else { await prefs.setString(_kOpenAiKey, key); }
  }

  static Future<String> getOpenAiModel() async =>
      (await SharedPreferences.getInstance()).getString(_kOpenAiModel) ?? defaultOpenAiModel;

  static Future<void> setOpenAiModel(String? model) async {
    final prefs = await SharedPreferences.getInstance();
    if (model == null || model.isEmpty) { await prefs.remove(_kOpenAiModel); }
    else { await prefs.setString(_kOpenAiModel, model); }
  }

  // ── 전체 초기화 ───────────────────────────────────────────────────────────
  static Future<void> resetAll() async {
    final prefs = await SharedPreferences.getInstance();
    await Future.wait([
      prefs.remove(_kApiKey),
      prefs.remove(_kProxyUrl),
      prefs.remove(_kModel),
      prefs.remove(_kProvider),
      prefs.remove(_kGeminiKey),
      prefs.remove(_kGeminiModel),
      prefs.remove(_kOpenAiKey),
      prefs.remove(_kOpenAiModel),
    ]);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  공통 응답 wrapper
// ══════════════════════════════════════════════════════════════════════════════

class ClaudeResponse {
  final String text;
  final Map<String, dynamic>? parsedJson;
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

// ══════════════════════════════════════════════════════════════════════════════
//  예외
// ══════════════════════════════════════════════════════════════════════════════

class ClaudeApiException implements Exception {
  final String code;
  final String message;
  ClaudeApiException(this.code, this.message);

  @override
  String toString() => 'ClaudeApiException($code): $message';
}

// ══════════════════════════════════════════════════════════════════════════════
//  LLM API 서비스 (Claude + Gemini + OpenAI 통합)
// ══════════════════════════════════════════════════════════════════════════════

class ClaudeApiService {
  // Claude 엔드포인트
  static const _claudeEndpoint   = 'https://api.anthropic.com/v1/messages';
  static const _claudeApiVersion = '2023-06-01';

  // Gemini 엔드포인트 템플릿
  static const _geminiEndpointBase =
      'https://generativelanguage.googleapis.com/v1beta/models';

  // OpenAI 엔드포인트
  static const _openAiEndpoint = 'https://api.openai.com/v1/chat/completions';

  final http.Client _client;

  ClaudeApiService({http.Client? client}) : _client = client ?? http.Client();

  // ── 공개 API ─────────────────────────────────────────────────────────────

  /// A+C Hybrid 해석 전용 요청.
  Future<ClaudeResponse> sendInterpretationRequest({
    required String systemPrompt,
    required String userPrompt,
  }) =>
      sendSLSAnalysisRequest(
        systemPrompt: systemPrompt,
        userPrompt: userPrompt,
        maxTokens: 4096,
        temperature: 0.1,
      );

  /// 분석 요청 전송 — 설정된 프로바이더(Claude / Gemini / OpenAI)로 자동 라우팅.
  Future<ClaudeResponse> sendSLSAnalysisRequest({
    required String systemPrompt,
    required String userPrompt,
    int maxTokens = 4096,
    double temperature = 0.1,
  }) async {
    final provider = await ClaudeApiConfig.getProvider();
    switch (provider) {
      case LlmProvider.gemini:
        return _sendGeminiRequest(
          systemPrompt: systemPrompt,
          userPrompt: userPrompt,
          maxTokens: maxTokens,
          temperature: temperature,
        );
      case LlmProvider.openai:
        return _sendOpenAiRequest(
          systemPrompt: systemPrompt,
          userPrompt: userPrompt,
          maxTokens: maxTokens,
          temperature: temperature,
        );
      case LlmProvider.claude:
        return _sendClaudeRequest(
          systemPrompt: systemPrompt,
          userPrompt: userPrompt,
          maxTokens: maxTokens,
          temperature: temperature,
        );
    }
  }

  // ── Claude 구현 ───────────────────────────────────────────────────────────

  Future<ClaudeResponse> _sendClaudeRequest({
    required String systemPrompt,
    required String userPrompt,
    required int maxTokens,
    required double temperature,
  }) async {
    final model    = await ClaudeApiConfig.getModel();
    final proxyUrl = await ClaudeApiConfig.getProxyUrl();
    final apiKey   = await ClaudeApiConfig.getApiKey();

    if ((proxyUrl == null || proxyUrl.isEmpty) &&
        (apiKey   == null || apiKey.isEmpty)) {
      throw ClaudeApiException(
        'no_api_key',
        'Claude API 키 또는 서버 프록시 URL이 설정되지 않았습니다.',
      );
    }

    final body = {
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
    final endpoint = useProxy ? proxyUrl : _claudeEndpoint;

    final headers = <String, String>{'Content-Type': 'application/json'};
    if (!useProxy) {
      headers['x-api-key'] = apiKey!;
      headers['anthropic-version'] = _claudeApiVersion;
    }

    final res = await _post(endpoint, headers, body);
    _checkStatus(res, 'Claude');

    late Map<String, dynamic> json;
    try {
      json = jsonDecode(res.body) as Map<String, dynamic>;
    } catch (e) {
      throw ClaudeApiException('parse', '응답 JSON 파싱 실패: $e');
    }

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
    if (text.isEmpty) throw ClaudeApiException('parse', 'Claude 응답에 텍스트가 없습니다.');

    final usage = (json['usage'] as Map?) ?? const {};
    return ClaudeResponse(
      text: text,
      parsedJson: _extractJsonObject(text),
      inputTokens:  (usage['input_tokens']  as num?)?.toInt() ?? 0,
      outputTokens: (usage['output_tokens'] as num?)?.toInt() ?? 0,
      stopReason: (json['stop_reason'] ?? '').toString(),
    );
  }

  // ── Gemini 구현 ───────────────────────────────────────────────────────────

  Future<ClaudeResponse> _sendGeminiRequest({
    required String systemPrompt,
    required String userPrompt,
    required int maxTokens,
    required double temperature,
  }) async {
    final apiKey = await ClaudeApiConfig.getGeminiApiKey();
    if (apiKey == null || apiKey.isEmpty) {
      throw ClaudeApiException(
        'no_api_key',
        'Gemini API 키가 설정되지 않았습니다. 설정 화면에서 입력해주세요.',
      );
    }

    var model    = await ClaudeApiConfig.getGeminiModel();
    var endpoint = '$_geminiEndpointBase/$model:generateContent?key=$apiKey';

    final body = {
      'system_instruction': {
        'parts': [{'text': systemPrompt}],
      },
      'contents': [
        {
          'role': 'user',
          'parts': [{'text': userPrompt}],
        }
      ],
      'generationConfig': {
        'maxOutputTokens': maxTokens,
        'temperature': temperature,
      },
    };

    final headers = {'Content-Type': 'application/json'};
    var res = await _post(endpoint, headers, body);

    // 404 → 모델명 자동 복구
    if (res.statusCode == 404) {
      final fallback = await _findFirstAvailableGeminiModel(apiKey);
      if (fallback != null && fallback != model) {
        debugPrint('[GeminiApiService] "$model" 사용 불가 → "$fallback"으로 자동 전환');
        await ClaudeApiConfig.setGeminiModel(fallback);
        model    = fallback;
        endpoint = '$_geminiEndpointBase/$model:generateContent?key=$apiKey';
        res = await _post(endpoint, headers, body);
      } else {
        final available = await listAvailableGeminiModels(apiKey);
        throw ClaudeApiException(
          'server',
          'Gemini 모델 "$model"을 사용할 수 없습니다. '
          '설정 화면에서 다음 모델 중 하나로 변경하세요:\n'
          '${available.take(10).join("\n")}',
        );
      }
    }
    _checkStatus(res, 'Gemini');

    late Map<String, dynamic> json;
    try {
      json = jsonDecode(res.body) as Map<String, dynamic>;
    } catch (e) {
      throw ClaudeApiException('parse', 'Gemini 응답 JSON 파싱 실패: $e');
    }

    final candidates = json['candidates'] as List?;
    if (candidates == null || candidates.isEmpty) {
      throw ClaudeApiException('parse', 'Gemini 응답에 candidates가 없습니다.');
    }
    final parts = (candidates[0]['content']?['parts'] as List?);
    String text = '';
    if (parts != null) {
      for (final p in parts) {
        if (p is Map && p['text'] != null) {
          text = p['text'].toString();
          if (text.isNotEmpty) break;
        }
      }
    }
    if (text.isEmpty) throw ClaudeApiException('parse', 'Gemini 응답에 텍스트가 없습니다.');

    final usage        = (json['usageMetadata'] as Map?) ?? const {};
    final finishReason = (candidates[0]['finishReason'] ?? '').toString();

    debugPrint('[GeminiApiService] tokens: '
        'in=${usage['promptTokenCount']} out=${usage['candidatesTokenCount']}');

    return ClaudeResponse(
      text: text,
      parsedJson: _extractJsonObject(text),
      inputTokens:  (usage['promptTokenCount']     as num?)?.toInt() ?? 0,
      outputTokens: (usage['candidatesTokenCount'] as num?)?.toInt() ?? 0,
      stopReason: finishReason,
    );
  }

  // ── OpenAI 구현 ───────────────────────────────────────────────────────────

  Future<ClaudeResponse> _sendOpenAiRequest({
    required String systemPrompt,
    required String userPrompt,
    required int maxTokens,
    required double temperature,
  }) async {
    final apiKey = await ClaudeApiConfig.getOpenAiApiKey();
    if (apiKey == null || apiKey.isEmpty) {
      throw ClaudeApiException(
        'no_api_key',
        'OpenAI API 키가 설정되지 않았습니다. 설정 화면에서 입력해주세요.',
      );
    }

    final model = await ClaudeApiConfig.getOpenAiModel();

    final body = {
      'model': model,
      'max_tokens': maxTokens,
      'temperature': temperature,
      'messages': [
        {'role': 'system', 'content': systemPrompt},
        {'role': 'user',   'content': userPrompt},
      ],
    };

    final headers = <String, String>{
      'Content-Type':  'application/json',
      'Authorization': 'Bearer $apiKey',
    };

    final res = await _post(_openAiEndpoint, headers, body);
    _checkStatus(res, 'OpenAI');

    late Map<String, dynamic> json;
    try {
      json = jsonDecode(res.body) as Map<String, dynamic>;
    } catch (e) {
      throw ClaudeApiException('parse', 'OpenAI 응답 JSON 파싱 실패: $e');
    }

    // OpenAI Chat Completions 응답 파싱
    final choices = json['choices'] as List?;
    if (choices == null || choices.isEmpty) {
      throw ClaudeApiException('parse', 'OpenAI 응답에 choices가 없습니다.');
    }
    final text = (choices[0]['message']?['content'] ?? '').toString();
    if (text.isEmpty) throw ClaudeApiException('parse', 'OpenAI 응답에 텍스트가 없습니다.');

    final usage        = (json['usage'] as Map?) ?? const {};
    final finishReason = (choices[0]['finish_reason'] ?? '').toString();

    debugPrint('[OpenAiService] model=$model tokens: '
        'in=${usage['prompt_tokens']} out=${usage['completion_tokens']}');

    return ClaudeResponse(
      text: text,
      parsedJson: _extractJsonObject(text),
      inputTokens:  (usage['prompt_tokens']     as num?)?.toInt() ?? 0,
      outputTokens: (usage['completion_tokens'] as num?)?.toInt() ?? 0,
      stopReason: finishReason,
    );
  }

  // ── Gemini 모델 조회 ──────────────────────────────────────────────────────

  Future<List<String>> listAvailableGeminiModels(String apiKey) async {
    try {
      final url = 'https://generativelanguage.googleapis.com/v1beta/models?key=$apiKey';
      final res = await _client.get(Uri.parse(url)).timeout(const Duration(seconds: 30));
      if (res.statusCode != 200) return const [];
      final body   = jsonDecode(res.body) as Map<String, dynamic>;
      final models = body['models'] as List? ?? const [];
      final result = <String>[];
      for (final m in models) {
        if (m is! Map) continue;
        final methods = (m['supportedGenerationMethods'] as List?) ?? const [];
        if (!methods.contains('generateContent')) continue;
        final name = (m['name'] ?? '').toString();
        if (name.isNotEmpty) result.add(name);
      }
      return result;
    } catch (e) {
      debugPrint('[GeminiApiService] ListModels 예외: $e');
      return const [];
    }
  }

  Future<String?> _findFirstAvailableGeminiModel(String apiKey) async {
    final list = await listAvailableGeminiModels(apiKey);
    if (list.isEmpty) return null;
    final prefs = ['flash-latest', 'gemini-1.5-flash', 'gemini-1.5-flash-8b'];
    for (final pref in prefs) {
      final hit = list.firstWhere((n) => n.contains(pref), orElse: () => '');
      if (hit.isNotEmpty) return hit.replaceFirst('models/', '');
    }
    return list.first.replaceFirst('models/', '');
  }

  // ── 공통 헬퍼 ─────────────────────────────────────────────────────────────

  Future<http.Response> _post(
    String endpoint,
    Map<String, String> headers,
    Map<String, dynamic> body,
  ) async {
    try {
      return await _client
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
  }

  void _checkStatus(http.Response res, String provider) {
    if (res.statusCode == 429) {
      throw ClaudeApiException('rate_limit',
          '$provider API 사용량 한도 초과. 잠시 후 다시 시도해주세요.');
    }
    if (res.statusCode >= 500) {
      throw ClaudeApiException(
          'server', '$provider 서버 오류 (${res.statusCode}): ${_safeErrBody(res.body)}');
    }
    if (res.statusCode != 200) {
      throw ClaudeApiException(
          'server', '$provider 응답 오류 (${res.statusCode}): ${_safeErrBody(res.body)}');
    }
  }

  static Map<String, dynamic>? _extractJsonObject(String text) {
    String candidate = text.trim();

    final fenceMatch = RegExp(
      r'```(?:json)?\s*([\s\S]*?)\s*```',
      multiLine: true,
    ).firstMatch(candidate);
    if (fenceMatch != null) candidate = fenceMatch.group(1) ?? candidate;

    final firstBrace = candidate.indexOf('{');
    final lastBrace  = candidate.lastIndexOf('}');
    if (firstBrace == -1 || lastBrace == -1 || lastBrace <= firstBrace) return null;
    candidate = candidate.substring(firstBrace, lastBrace + 1);

    try {
      final decoded = jsonDecode(candidate);
      if (decoded is Map<String, dynamic>) return decoded;
      return null;
    } catch (e) {
      debugPrint('[LlmApiService] JSON decode failed: $e');
      return null;
    }
  }

  static String _safeErrBody(String body) {
    if (body.isEmpty) return '(empty)';
    try {
      final j = jsonDecode(body);
      if (j is Map && j['error'] != null) return j['error'].toString();
    } catch (_) {}
    return body.length > 500 ? '${body.substring(0, 500)}...' : body;
  }

  void dispose() => _client.close();
}
