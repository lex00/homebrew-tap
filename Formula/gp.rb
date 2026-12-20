class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.34"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.34/gp-aarch64-apple-darwin.tar.gz"
      sha256 "8bd212b0b1d8693e364e0388ca941974aa6cdb5fd8d2f91d007226d2a3c030c5"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.34/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5256377a7504a40d0b99bec44b3b1f80413bd7cd0200db2c8a47aa888d918bef"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.34/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e3721a59300834ebf302228142a0cd9d009cade0c4a776cac3ab2e46c85a967"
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
