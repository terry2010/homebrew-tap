cask "retrovid" do
  version "0.9.19"
  sha256 "3d4ca5e439cf05ae552028b7b2edb9b201609ce9082548306849f4417062c06e"

  url "https://github.com/terry2010/retrovid/releases/download/v#{version}/RetroVid-#{version}-macos.dmg"
  name "RetroVid"
  desc "Stream or convert videos for Nintendo 3DS, PSP & PS Vita"
  homepage "https://github.com/terry2010/retrovid"

  depends_on arch: :arm64

  app "RetroVid.app"

  caveats <<~EOS
    RetroVid is ad-hoc signed. On first launch: right-click the app → Open,
    or remove the quarantine flag:
      xattr -dr com.apple.quarantine /Applications/RetroVid.app
  EOS

  zap trash: [
    "~/Library/Application Support/retrovid",
    "~/Library/Caches/retrovid-hls",
    "~/Library/Caches/retrovid-live",
    "~/.config/retrovid",
  ]
end
