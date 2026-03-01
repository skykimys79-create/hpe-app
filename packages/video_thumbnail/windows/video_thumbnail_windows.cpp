// Copyright 2026
#include "include/video_thumbnail/video_thumbnail_plugin.h"

#include <flutter/plugin_registrar_windows.h>

#include "video_thumbnail_plugin.h"

void VideoThumbnailPluginRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  video_thumbnail::VideoThumbnailPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
