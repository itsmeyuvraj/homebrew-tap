cask "luma" do
  version "1.0.4"
  sha256 "2fdf646d66cfd8cfa8df27754d5bf22fde0e6ff26754fefda476dbe37d4676c0"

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
