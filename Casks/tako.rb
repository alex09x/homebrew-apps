cask "tako" do
  version "0.2.4"
  sha256 "bf4fd0f647fc39d928d4d25e9dd3e40a22a0b47a1720dee321a0f6e78525cade"

  url "https://github.com/alex09x/tako/releases/download/v#{version}/Tako-#{version}.dmg"
  name "Tako"
  desc "Fast, lightweight terminal engine with native macOS Metal renderer"
  homepage "https://takocore.com"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Tako.app"
  binary "#{appdir}/Tako.app/Contents/MacOS/Tako", target: "tako"
  binary "#{appdir}/Tako.app/Contents/MacOS/takoctl", target: "takoctl"

  zap trash: [
    "~/.config/tako",
    "~/Library/Application Support/com.tako-core.terminal",
    "~/Library/Preferences/com.tako-core.terminal.plist",
    "~/Library/Saved Application State/com.tako-core.terminal.savedState",
  ]

  caveats <<~EOS
    Open Tako once from Applications before using takoctl, and click Open
    if macOS asks for confirmation. Until that first launch is approved,
    macOS holds takoctl before it starts, so a command waits without output.
  EOS
end
