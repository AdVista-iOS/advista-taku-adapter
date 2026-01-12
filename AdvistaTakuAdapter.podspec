Pod::Spec.new do |s|
  s.name             = 'AdvistaTakuAdapter'
  s.version          = '1.0.0'
  s.summary          = 'Advista Taku Adapter for AnyThinkSDK'
  s.description      = <<-DESC
  Advista Custom Adapter provides integration between Advista SDK and AnyThinkSDK.
  This adapter supports Native, Interstitial, and Splash ad formats.
  
  **重要：** 使用此 Adapter 需要手动添加以下依赖到你的 Podfile：
  - pod 'AnyThinkiOS', '6.4.92'
  - pod 'advista', '~> 1.0.1'
  
  此 Adapter 不会自动安装这些依赖，请确保在使用前已添加。
                       DESC

  s.homepage         = 'https://github.com/Tuiyi-Advista/Advista-taku'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'Advista' => '819473904@qq.com' }
  s.source           = { :http => "https://github.com/Tuiyi-Advista/Advista-taku/releases/download/#{s.version}/taku.zip" }

  s.ios.deployment_target = '12.0'
  s.requires_arc = true

  # 设置为静态框架，以兼容静态依赖（如 AnyThinkiOS）
  # s.static_framework = true

  s.source_files = 'taku/**/*.{h,m}'
  s.public_header_files = 'taku/**/*.h'
  
  # 不声明依赖，让用户自己管理
  # 发布命令：pod trunk push AdvistaTakuAdapter.podspec --skip-tests --skip-import-validation --allow-warnings --verbose
  # 
  # 如果需要本地验证编译，临时取消下面的注释：
  # s.dependency 'AnyThinkiOS', '6.4.92'
  # s.dependency 'advista', '~> 1.0.1'
  # 验证后记得重新注释掉再发布
end

