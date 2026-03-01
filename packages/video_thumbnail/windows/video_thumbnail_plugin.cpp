// Copyright 2026
#include "video_thumbnail_plugin.h"

#include <flutter/method_channel.h>
#include <flutter/standard_method_codec.h>
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>
#ifdef min
#undef min
#endif
#ifdef max
#undef max
#endif
#include <wrl/client.h>
#include <mfapi.h>
#include <mfidl.h>
#include <mfreadwrite.h>
#include <propvarutil.h>
#include <wincodec.h>

#include <algorithm>
#include <filesystem>
#include <memory>
#include <sstream>
#include <string>
#include <vector>

namespace video_thumbnail {

namespace {

using flutter::EncodableMap;
using flutter::EncodableValue;
using Microsoft::WRL::ComPtr;

constexpr int kFormatJpeg = 0;
constexpr int kFormatPng = 1;
constexpr int kFormatWebp = 2;

std::wstring Utf8ToWide(const std::string& utf8_string) {
  if (utf8_string.empty()) {
    return std::wstring();
  }
  int target_length =
      ::MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, utf8_string.data(),
                            static_cast<int>(utf8_string.length()), nullptr, 0);
  if (target_length == 0) {
    return std::wstring();
  }
  std::wstring utf16_string;
  utf16_string.resize(target_length);
  int converted_length =
      ::MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, utf8_string.data(),
                            static_cast<int>(utf8_string.length()),
                            utf16_string.data(), target_length);
  if (converted_length == 0) {
    return std::wstring();
  }
  return utf16_string;
}

std::string WideToUtf8(const std::wstring& wide_string) {
  if (wide_string.empty()) {
    return std::string();
  }
  int target_length = ::WideCharToMultiByte(
      CP_UTF8, WC_ERR_INVALID_CHARS, wide_string.data(),
      static_cast<int>(wide_string.length()), nullptr, 0, nullptr, nullptr);
  if (target_length == 0) {
    return std::string();
  }
  std::string utf8_string;
  utf8_string.resize(target_length);
  int converted_length = ::WideCharToMultiByte(
      CP_UTF8, WC_ERR_INVALID_CHARS, wide_string.data(),
      static_cast<int>(wide_string.length()), utf8_string.data(), target_length,
      nullptr, nullptr);
  if (converted_length == 0) {
    return std::string();
  }
  return utf8_string;
}

int64_t GetIntArgument(const EncodableMap& args, const std::string& key,
                       int64_t default_value) {
  auto it = args.find(EncodableValue(key));
  if (it == args.end()) {
    return default_value;
  }
  if (const auto* value = std::get_if<int64_t>(&it->second)) {
    return *value;
  }
  if (const auto* value = std::get_if<double>(&it->second)) {
    return static_cast<int64_t>(*value);
  }
  return default_value;
}

std::string GetStringArgument(const EncodableMap& args,
                              const std::string& key) {
  auto it = args.find(EncodableValue(key));
  if (it == args.end()) {
    return std::string();
  }
  if (const auto* value = std::get_if<std::string>(&it->second)) {
    return *value;
  }
  return std::string();
}

GUID GetContainerFormat(int format_index) {
  if (format_index == kFormatJpeg) {
    return GUID_ContainerFormatJpeg;
  }
  if (format_index == kFormatPng || format_index == kFormatWebp) {
    return GUID_ContainerFormatPng;
  }
  return GUID_ContainerFormatPng;
}

std::wstring GetFileExtension(int format_index) {
  if (format_index == kFormatJpeg) {
    return L".jpg";
  }
  if (format_index == kFormatPng) {
    return L".png";
  }
  if (format_index == kFormatWebp) {
    return L".webp";
  }
  return L".png";
}

HRESULT ReadVideoFrameBGRA(const std::wstring& video_path, int64_t time_ms,
                           UINT* out_width, UINT* out_height, UINT* out_stride,
                           std::vector<uint8_t>* out_pixels) {
  if (!out_width || !out_height || !out_stride || !out_pixels) {
    return E_INVALIDARG;
  }

  HRESULT hr = MFStartup(MF_VERSION);
  if (FAILED(hr)) {
    return hr;
  }

  ComPtr<IMFAttributes> attributes;
  hr = MFCreateAttributes(&attributes, 1);
  if (FAILED(hr)) {
    MFShutdown();
    return hr;
  }
  attributes->SetUINT32(MF_SOURCE_READER_ENABLE_VIDEO_PROCESSING, TRUE);

  ComPtr<IMFSourceReader> reader;
  hr = MFCreateSourceReaderFromURL(video_path.c_str(), attributes.Get(),
                                   &reader);
  if (FAILED(hr)) {
    MFShutdown();
    return hr;
  }

  ComPtr<IMFMediaType> type;
  hr = MFCreateMediaType(&type);
  if (FAILED(hr)) {
    MFShutdown();
    return hr;
  }
  hr = type->SetGUID(MF_MT_MAJOR_TYPE, MFMediaType_Video);
  if (FAILED(hr)) {
    MFShutdown();
    return hr;
  }
  hr = type->SetGUID(MF_MT_SUBTYPE, MFVideoFormat_RGB32);
  if (FAILED(hr)) {
    MFShutdown();
    return hr;
  }
  hr = reader->SetCurrentMediaType(
      static_cast<DWORD>(MF_SOURCE_READER_FIRST_VIDEO_STREAM), nullptr,
      type.Get());
  if (FAILED(hr)) {
    MFShutdown();
    return hr;
  }

  PROPVARIANT position;
  PropVariantInit(&position);
  position.vt = VT_I8;
  position.hVal.QuadPart = time_ms * 10000;  // 100-ns units
  reader->SetCurrentPosition(GUID_NULL, position);
  PropVariantClear(&position);

  DWORD flags = 0;
  ComPtr<IMFSample> sample;
  for (;;) {
    hr = reader->ReadSample(
        static_cast<DWORD>(MF_SOURCE_READER_FIRST_VIDEO_STREAM), 0, nullptr,
        &flags, nullptr, &sample);
    if (FAILED(hr)) {
      MFShutdown();
      return hr;
    }
    if (flags & MF_SOURCE_READERF_ENDOFSTREAM) {
      MFShutdown();
      return E_FAIL;
    }
    if (sample) {
      break;
    }
  }

  ComPtr<IMFMediaType> current_type;
  hr = reader->GetCurrentMediaType(
      static_cast<DWORD>(MF_SOURCE_READER_FIRST_VIDEO_STREAM),
      &current_type);
  if (FAILED(hr)) {
    MFShutdown();
    return hr;
  }

  UINT32 width = 0;
  UINT32 height = 0;
  hr = MFGetAttributeSize(current_type.Get(), MF_MT_FRAME_SIZE, &width,
                          &height);
  if (FAILED(hr)) {
    MFShutdown();
    return hr;
  }

  ComPtr<IMFMediaBuffer> buffer;
  hr = sample->ConvertToContiguousBuffer(&buffer);
  if (FAILED(hr)) {
    MFShutdown();
    return hr;
  }

  BYTE* data = nullptr;
  DWORD max_len = 0;
  DWORD cur_len = 0;
  hr = buffer->Lock(&data, &max_len, &cur_len);
  if (FAILED(hr)) {
    MFShutdown();
    return hr;
  }

  out_pixels->assign(data, data + cur_len);
  buffer->Unlock();

  *out_width = width;
  *out_height = height;
  if (height > 0) {
    *out_stride = cur_len / height;
  } else {
    *out_stride = width * 4;
  }

  MFShutdown();
  return S_OK;
}

HRESULT EncodeImage(const std::vector<uint8_t>& bgra, UINT width, UINT height,
                    UINT stride, int format_index, int quality, int max_width,
                    int max_height, std::vector<uint8_t>* out_bytes) {
  if (!out_bytes) {
    return E_INVALIDARG;
  }

  ComPtr<IWICImagingFactory> factory;
  HRESULT hr =
      CoCreateInstance(CLSID_WICImagingFactory, nullptr, CLSCTX_INPROC_SERVER,
                       IID_PPV_ARGS(&factory));
  if (FAILED(hr)) {
    return hr;
  }

  ComPtr<IWICBitmap> bitmap;
  if (stride == 0) {
    stride = width * 4;
  }

  hr = factory->CreateBitmapFromMemory(
      width, height, GUID_WICPixelFormat32bppBGRA, stride,
      static_cast<UINT>(bgra.size()),
      const_cast<BYTE*>(bgra.data()), &bitmap);
  if (FAILED(hr)) {
    return hr;
  }

  UINT target_width = width;
  UINT target_height = height;
  if (max_width > 0 || max_height > 0) {
    double scale = 1.0;
    if (max_width > 0) {
      scale = std::min(scale, static_cast<double>(max_width) / width);
    }
    if (max_height > 0) {
      scale = std::min(scale, static_cast<double>(max_height) / height);
    }
    if (scale < 1.0) {
      target_width = std::max<UINT>(1, static_cast<UINT>(width * scale));
      target_height = std::max<UINT>(1, static_cast<UINT>(height * scale));
    }
  }

  ComPtr<IWICBitmapSource> source = bitmap;
  if (target_width != width || target_height != height) {
    ComPtr<IWICBitmapScaler> scaler;
    hr = factory->CreateBitmapScaler(&scaler);
    if (FAILED(hr)) {
      return hr;
    }
    hr = scaler->Initialize(bitmap.Get(), target_width, target_height,
                            WICBitmapInterpolationModeFant);
    if (FAILED(hr)) {
      return hr;
    }
    source = scaler;
  }

  GUID container = GetContainerFormat(format_index);
  ComPtr<IWICBitmapEncoder> encoder;
  hr = factory->CreateEncoder(container, nullptr, &encoder);
  if (FAILED(hr)) {
    return hr;
  }

  ComPtr<IStream> stream;
  hr = CreateStreamOnHGlobal(nullptr, TRUE, &stream);
  if (FAILED(hr)) {
    return hr;
  }

  hr = encoder->Initialize(stream.Get(), WICBitmapEncoderNoCache);
  if (FAILED(hr)) {
    return hr;
  }

  ComPtr<IWICBitmapFrameEncode> frame;
  ComPtr<IPropertyBag2> props;
  hr = encoder->CreateNewFrame(&frame, &props);
  if (FAILED(hr)) {
    return hr;
  }

  if (format_index == kFormatJpeg && props) {
    PROPBAG2 option = {};
    option.pstrName = const_cast<LPOLESTR>(L"ImageQuality");
    VARIANT value;
    VariantInit(&value);
    value.vt = VT_R4;
    float quality_factor =
        std::clamp(static_cast<float>(quality) / 100.0f, 0.1f, 1.0f);
    value.fltVal = quality_factor;
    props->Write(1, &option, &value);
    VariantClear(&value);
  }

  hr = frame->Initialize(props.Get());
  if (FAILED(hr)) {
    return hr;
  }

  hr = frame->SetSize(target_width, target_height);
  if (FAILED(hr)) {
    return hr;
  }

  WICPixelFormatGUID pixel_format = GUID_WICPixelFormat32bppBGRA;
  hr = frame->SetPixelFormat(&pixel_format);
  if (FAILED(hr)) {
    return hr;
  }

  hr = frame->WriteSource(source.Get(), nullptr);
  if (FAILED(hr)) {
    return hr;
  }

  hr = frame->Commit();
  if (FAILED(hr)) {
    return hr;
  }

  hr = encoder->Commit();
  if (FAILED(hr)) {
    return hr;
  }

  STATSTG stats = {};
  hr = stream->Stat(&stats, STATFLAG_NONAME);
  if (FAILED(hr)) {
    return hr;
  }

  ULONG size = static_cast<ULONG>(stats.cbSize.QuadPart);
  if (size == 0) {
    return E_FAIL;
  }

  out_bytes->resize(size);
  LARGE_INTEGER zero = {};
  stream->Seek(zero, STREAM_SEEK_SET, nullptr);
  ULONG bytes_read = 0;
  hr = stream->Read(out_bytes->data(), size, &bytes_read);
  if (FAILED(hr)) {
    return hr;
  }
  out_bytes->resize(bytes_read);
  return S_OK;
}

HRESULT GenerateThumbnailBytes(const std::wstring& video_path, int64_t time_ms,
                               int max_width, int max_height,
                               int format_index, int quality,
                               std::vector<uint8_t>* out_bytes) {
  HRESULT hr = CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);
  bool com_initialized = SUCCEEDED(hr);
  if (hr == RPC_E_CHANGED_MODE) {
    com_initialized = false;
  }

  UINT width = 0;
  UINT height = 0;
  UINT stride = 0;
  std::vector<uint8_t> pixels;
  hr = ReadVideoFrameBGRA(video_path, time_ms, &width, &height, &stride,
                          &pixels);
  if (FAILED(hr)) {
    if (com_initialized) {
      CoUninitialize();
    }
    return hr;
  }

  hr = EncodeImage(pixels, width, height, stride, format_index, quality,
                   max_width, max_height, out_bytes);

  if (com_initialized) {
    CoUninitialize();
  }
  return hr;
}

std::wstring BuildOutputPath(const std::wstring& video_path,
                             const std::wstring& requested_path,
                             int format_index, int64_t time_ms) {
  std::filesystem::path output_path;
  if (requested_path.empty()) {
    output_path = std::filesystem::path(video_path).parent_path();
  } else {
    output_path = std::filesystem::path(requested_path);
  }

  const std::wstring ext = GetFileExtension(format_index);
  if (output_path.has_extension()) {
    return output_path.wstring();
  }

  if (!output_path.empty() && !std::filesystem::exists(output_path)) {
    std::filesystem::create_directories(output_path);
  }

  std::wstringstream filename;
  filename << L"thumb_" << time_ms << ext;
  return (output_path / filename.str()).wstring();
}

}  // namespace

// static
void VideoThumbnailPlugin::RegisterWithRegistrar(
    flutter::PluginRegistrarWindows* registrar) {
  auto plugin = std::make_unique<VideoThumbnailPlugin>(registrar);
  registrar->AddPlugin(std::move(plugin));
}

VideoThumbnailPlugin::VideoThumbnailPlugin(
    flutter::PluginRegistrarWindows* registrar) {
  channel_ = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      registrar->messenger(), "plugins.justsoft.xyz/video_thumbnail",
      &flutter::StandardMethodCodec::GetInstance());

  channel_->SetMethodCallHandler(
      [this](const auto& call, auto result) {
        HandleMethodCall(call, std::move(result));
      });
}

VideoThumbnailPlugin::~VideoThumbnailPlugin() = default;

void VideoThumbnailPlugin::HandleMethodCall(
    const flutter::MethodCall<flutter::EncodableValue>& call,
    std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
  const auto* arguments = std::get_if<EncodableMap>(call.arguments());
  if (!arguments) {
    result->Error("invalid_args", "Expected argument map.");
    return;
  }

  const std::string video = GetStringArgument(*arguments, "video");
  if (video.empty()) {
    result->Error("invalid_args", "Missing video path.");
    return;
  }

  const int format =
      static_cast<int>(GetIntArgument(*arguments, "format", kFormatPng));
  const int max_height =
      static_cast<int>(GetIntArgument(*arguments, "maxh", 0));
  const int max_width =
      static_cast<int>(GetIntArgument(*arguments, "maxw", 0));
  const int64_t time_ms = GetIntArgument(*arguments, "timeMs", 0);
  const int quality =
      static_cast<int>(GetIntArgument(*arguments, "quality", 75));

  std::vector<uint8_t> image_bytes;
  const std::wstring video_path = Utf8ToWide(video);
  HRESULT hr = GenerateThumbnailBytes(video_path, time_ms, max_width,
                                      max_height, format, quality,
                                      &image_bytes);
  if (FAILED(hr) || image_bytes.empty()) {
    std::ostringstream message;
    message << "Thumbnail generation failed (HRESULT: 0x" << std::hex << hr
            << ")";
    result->Error("thumbnail_error", message.str());
    return;
  }

  if (call.method_name() == "data") {
    result->Success(EncodableValue(image_bytes));
    return;
  }

  if (call.method_name() == "file") {
    const std::string requested_path =
        GetStringArgument(*arguments, "path");
    std::wstring output_path =
        BuildOutputPath(video_path, Utf8ToWide(requested_path), format, time_ms);
    std::filesystem::path output_fs(output_path);
    if (output_fs.has_parent_path()) {
      std::filesystem::create_directories(output_fs.parent_path());
    }

    HANDLE file_handle = ::CreateFileW(
        output_path.c_str(), GENERIC_WRITE, 0, nullptr, CREATE_ALWAYS,
        FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file_handle == INVALID_HANDLE_VALUE) {
      result->Error("thumbnail_error", "Failed to create output file.");
      return;
    }
    DWORD written = 0;
    BOOL ok = ::WriteFile(file_handle, image_bytes.data(),
                          static_cast<DWORD>(image_bytes.size()), &written,
                          nullptr);
    ::CloseHandle(file_handle);
    if (!ok || written != image_bytes.size()) {
      result->Error("thumbnail_error", "Failed to write output file.");
      return;
    }
    result->Success(EncodableValue(WideToUtf8(output_path)));
    return;
  }

  result->NotImplemented();
}

}  // namespace video_thumbnail
