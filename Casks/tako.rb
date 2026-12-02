cask "tako" do
  version "0.2.3"
  sha256 "ab92b2276c1a595810888a483d682e805b9f2d5506e43ec9448963bb50a1566b"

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
    Open Tako.app once and click Open if macOS asks for confirmation.
    Wait for a Tako window before running takoctl. Until you approve the
    first launch, takoctl can wait silently.
  EOS
end
