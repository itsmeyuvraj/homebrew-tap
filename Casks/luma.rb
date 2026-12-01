cask "luma" do
  version "1.0.1"
  sha256 "e9267b97d6cb55940a1e90df41206818959952565caec4fd6c097069dc8cbe27"

  url "https://raw.githubusercontent.com/itsmeyuvraj/homebrew-tap/main/Luma-#{version}.zip"
  name "Luma"
  desc "High-performance Metal media player"
  homepage "https://github.com/itsmeyuvraj/Luma"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Luma.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Luma.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Luma",
    "~/Library/Preferences/com.luma.player.app.plist",
    "~/Library/Saved Application State/com.luma.player.app.savedState",
  ]
end
