cask "retrovid" do
  version "0.9.19"
  sha256 "3d4ca5e439cf05ae552028b7b2edb9b201609ce9082548306849f4417062c06e"

  url "https://github.com/terry2010/retrovid/releases/download/v#{version}/RetroVid-#{version}-macos.dmg"
  name "RetroVid"
  desc "Stream or convert videos for Nintendo 3DS, PSP & PS Vita"
  homepage "https://github.com/terry2010/retrovid"

  depends_on arch: :arm64

  app "RetroVid.app"

  # ad-hoc 签名应用的 quarantine 根治——brew 主动安装即是明确授权，
  # quarantine 针对的是"浏览器下载不知情执行"场景，与包管理器安装无关。
  # 官方 cask 仓库政策不允许此操作，自建 tap 的意义即在于此：
  # 安装完双击即开，用户不需要知道 xattr 是什么
  postflight_steps do
    # 声明式 DSL（brew 7.x 新体系）：{{appdir}} 是模板 token 而非 ruby 变量——
    # 旧 system_command 写法在新 DSL 上下文里不存在（v0.9.19 实证报错）
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/RetroVid.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/retrovid",
    "~/Library/Caches/retrovid-hls",
    "~/Library/Caches/retrovid-live",
    "~/.config/retrovid",
  ]
end
