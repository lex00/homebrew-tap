class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.23"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.23/gp-aarch64-apple-darwin.tar.gz"
      sha256 "539ff9fa13ee7585b4cadcb4219cf4638b0590c72ad1d5fbe4427656625078fa"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.23/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f540448d16abaa3899887c42d4d4f94069778369eee17e7ed6845377db718c1f"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.23/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d83febd507a39649b0121ecec0b84aa142f973c5e0cd2160231c71dc4cffb66"
    end
  end

  def install
    bin.install "gp"
    doc.install "README.txt"
    # The archives up to 0.1.10 went out without this file (homebrew-tap
    # issue 1); scripts/release/check-archive.sh now refuses one without it.
    doc.install "THIRD-PARTY.md" if File.exist?("THIRD-PARTY.md")
  end

  test do
    assert_match "gp #{version}", shell_output("#{bin}/gp --version")
  end
end
