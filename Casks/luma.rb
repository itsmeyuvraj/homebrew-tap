cask "luma" do
  version "1.0.0"
  sha256 "e1134b3b1b1a892873e78fad8f209d0ff957663e3ebb409507979c77b4113916"

  url "https://raw.githubusercontent.com/itsmeyuvraj/homebrew-tap/main/Luma-#{version}.zip"

  name "Luma"
  desc "High‑performance macOS media player"
  homepage "https://github.com/itsmeyuvraj/Luma"

  app "Luma-#{version}/Luma.app"
end
