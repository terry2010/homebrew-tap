# homebrew-tap

Homebrew tap for [RetroVid](https://github.com/terry2010/retrovid) — stream or convert videos for Nintendo 3DS, PSP & PS Vita.

## Install

```bash
brew install --cask terry2010/tap/retrovid
```

Or:

```bash
brew tap terry2010/tap
brew install --cask retrovid
```

## Note

RetroVid is ad-hoc signed (not notarized). On first launch: right-click the app → **Open**, or remove the quarantine flag:

```bash
xattr -dr com.apple.quarantine /Applications/RetroVid.app
```

Apple Silicon (arm64) only for now.

## 中文

RetroVid 的 Homebrew tap。安装：`brew install --cask terry2010/tap/retrovid`。
应用为 ad-hoc 签名——首次启动右键 → 打开，或执行上面的 xattr 命令。目前仅支持 Apple Silicon。

## 日本語

RetroVid の Homebrew tap。インストール：`brew install --cask terry2010/tap/retrovid`。
ad-hoc 署名のため、初回起動は右クリック → 開く。現在 Apple Silicon のみ。
