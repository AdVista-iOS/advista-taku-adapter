Pod::Spec.new do |s|
  s.name             = 'advista-taku-adapter'
  s.version          = '1.2.0'
  s.summary          = 'Advista Taku Adapter for AnyThinkSDK'
  s.description      = <<-DESC
  Advista Custom Adapter provides integration between Advista SDK and AnyThinkSDK.
  This adapter supports Native, Interstitial, and Splash ad formats.
  
  支持两种使用方式：
  1. pod 'advista-taku-adapter' - 自动安装依赖（推荐）
  2. pod 'advista-taku-adapter/Core' - 仅安装适配器，依赖由用户管理
                       DESC

  s.homepage         = 'https://github.com/AdVista-iOS/advista-taku-adapter'
  s.license          = { :type => 'MIT' }
  s.author           = { 'Advista' => '819473904@qq.com' }
  s.source           = { :git => 'https://github.com/AdVista-iOS/advista-taku-adapter.git', :tag => s.version.to_s }

  s.ios.deployment_target = '12.0'
  s.requires_arc = true
  s.static_framework = true

  s.source_files = '**/*.{h,m}'
  s.public_header_files = '**/*.h'
end
