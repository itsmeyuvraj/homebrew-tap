cask "luma" do
  version "1.0.6"
  sha256 "fa228f4cfb0b2d2b9e54dc6355663bef55a2143d138efb7a86166687d51e8be1"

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
