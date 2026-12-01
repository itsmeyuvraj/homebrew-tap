cask "luma" do
  version "1.0.5"
  sha256 "bb491c5a6b54eb8dd4ec5b7442fc1d8e26da64045cfbb661596fd24facbdc5b6"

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
