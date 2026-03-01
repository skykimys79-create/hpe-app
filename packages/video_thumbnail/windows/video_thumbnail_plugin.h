// Copyright 2026
#ifndef VIDEO_THUMBNAIL_PLUGIN_H_
#define VIDEO_THUMBNAIL_PLUGIN_H_

#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>

#include <memory>
#include <string>

namespace video_thumbnail {

class VideoThumbnailPlugin : public flutter::Plugin {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows* registrar);

  explicit VideoThumbnailPlugin(flutter::PluginRegistrarWindows* registrar);
  ~VideoThumbnailPlugin() override;

  // Disallow copy and assign.
  VideoThumbnailPlugin(const VideoThumbnailPlugin&) = delete;
  VideoThumbnailPlugin& operator=(const VideoThumbnailPlugin&) = delete;

 private:
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;

  void HandleMethodCall(
      const flutter::MethodCall<flutter::EncodableValue>& call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);
};

}  // namespace video_thumbnail

#endif  // VIDEO_THUMBNAIL_PLUGIN_H_
