cask "luma" do
  version "1.0.7"
  sha256 "2f9ad3a22f87ec7fb78b3a731e7cb2b235214080acec6c7c2aa04ffcbe18af18"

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

  caveats <<~EOS
    Luma is ad-hoc signed (unnotarized). On a fresh Mac, if macOS Gatekeeper blocks launch, run:
      xattr -cr /Applications/Luma.app
    or install with:
      brew install --cask --no-quarantine itsmeyuvraj/tap/luma
  EOS
end
