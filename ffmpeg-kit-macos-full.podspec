Pod::Spec.new do |s|
  s.name              = "ffmpeg-kit-macos-full"
  s.version           = "6.0.0"
  s.summary           = "FFmpeg Kit macOS Full Build"
  s.description       = <<-DESC
  macOS FFmpegKit build packaged as XCFrameworks.
  This podspec itself is licensed MIT. The bundled FFmpeg/FFmpegKit binaries
  retain their original licenses (GPL/LGPL).
  DESC

  s.homepage          = "https://github.com/Appriqo/ffmpeg-kit-macos-full"
  s.license           = { :type => 'MIT', :file => 'LICENSE' }

  s.author            = { "Appriqo" => "admin@appriqo.com" }

  s.platform          = :osx, "10.12"
  s.requires_arc      = true
  s.static_framework  = true

  s.libraries         = "z", "bz2", "c++", "iconv"

  s.source = {
    :git => "https://github.com/Appriqo/ffmpeg-kit-macos-full.git",
    :tag => s.version.to_s
  }

  s.osx.frameworks = 
    "AudioToolbox",
    "AVFoundation",
    "CoreAudio",
    "CoreImage",
    "CoreMedia",
    "OpenCL",
    "OpenGL",
    "Security",
    "VideoToolbox"

  s.vendored_frameworks = [
    "Frameworks/ffmpegkit.xcframework",
    "Frameworks/libavcodec.xcframework",
    "Frameworks/libavdevice.xcframework",
    "Frameworks/libavfilter.xcframework",
    "Frameworks/libavformat.xcframework",
    "Frameworks/libavutil.xcframework",
    "Frameworks/libswresample.xcframework",
    "Frameworks/libswscale.xcframework"
  ]
end