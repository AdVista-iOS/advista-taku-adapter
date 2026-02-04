Pod::Spec.new do |s|
  s.name             = 'advista-taku-adapter'
  s.version          = '1.1.0'
  s.summary          = 'Advista Taku Adapter for AnyThinkSDK'
  s.description      = <<-DESC
  Advista Custom Adapter provides integration between Advista SDK and AnyThinkSDK.
  This adapter supports Native, Interstitial, and Splash ad formats.
  
  **重要：** 使用此 Adapter 需要手动添加以下依赖到你的 Podfile：
  - pod 'AnyThinkiOS', '6.4.92'
  - pod 'advista', '~> 1.1.0'
  
  此 Adapter 不会自动安装这些依赖，请确保在使用前已添加。
                       DESC

  s.homepage         = 'https://github.com/AdVista-iOS/advista-taku-adapter'
  s.license          = { :type => 'MIT' }
  s.author           = { 'Advista' => '819473904@qq.com' }
  s.source           = { :http => "https://github.com/AdVista-iOS/advista-taku-adapter/releases/download/#{s.version}/taku.zip" }

  s.ios.deployment_target = '12.0'
  s.requires_arc = true

  # 设置为静态框架，以兼容静态依赖（如 AnyThinkiOS）
  s.static_framework = true

  s.source_files = 'taku/**/*.{h,m}'
  s.public_header_files = 'taku/**/*.h'
  
  # 临时添加依赖以通过编译验证（发布时需要）
  # 注意：这些依赖声明不会强制用户安装，用户仍可在 Podfile 中自行管理版本
  s.dependency 'AnyThinkiOS', '6.5.42'
  s.dependency 'advista'
  
  # 发布命令（跳过部分验证）：
  # pod trunk push advista-taku-adapter.podspec --skip-tests --allow-warnings --verbose
end

