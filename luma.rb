class Luma < Formula
  desc "High‑performance macOS media player"
  homepage "https://github.com/itsmeyuvraj/Luma"
  url "https://raw.githubusercontent.com/itsmeyuvraj/homebrew-tap/main/Luma-1.0.0.zip"
  version "1.0.0"
  sha256 "db6a219dafa1813d900667c942192b39613a64f679111dda81ce5d46a1e00c3e"
  license "MIT"

  def install
    prefix.install "Luma.app"
    # Optional: expose CLI binary if present
    # bin.install_symlink prefix/"Luma.app/Contents/MacOS/Luma"
  end

  def caveats
    <<~EOS
      Luma is installed to:
        #{opt_prefix}/Luma.app

      You can open it with:
        open #{opt_prefix}/Luma.app
    EOS
  end

  test do
    assert_predicate opt_prefix/"Luma.app", :exist?
  end
end
