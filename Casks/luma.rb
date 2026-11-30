cask "luma" do
  version "1.0.0"
  sha256 "db6a219dafa1813d900667c942192b39613a64f679111dda81ce5d46a1e00c3e"

  url "https://raw.githubusercontent.com/itsmeyuvraj/homebrew-tap/main/Luma-#{version}.zip"

  name "Luma"
  desc "High‑performance macOS media player"
  homepage "https://github.com/itsmeyuvraj/Luma"

  app "dist/Luma.app"
end
