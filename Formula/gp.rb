class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.10/gp-aarch64-apple-darwin.tar.gz"
      sha256 "ecacf6c093515a3f6650f4a0c91b8b85f56961edcb3cd94f4cdcd71d25799797"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.10/gp-x86_64-apple-darwin.tar.gz"
      sha256 "bbcfdc81635bb8b171a57ffeec5e05eeda2574e35c62000b58b924bdf9720673"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.10/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ed094f00f18c3f64be2b7d93b4a1c97cad9b3bb7d9391e7dbd6497689e41c16"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.10/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a96eabfadfdc02a94c1fba543e66611a31fd3d610867eb75516819cdff53fb0"
    end
  end

  def install
    bin.install "gp"
    doc.install "README.txt"
    # The archives up to 0.1.10 went out without this file (issue 1).
    doc.install "THIRD-PARTY.md" if File.exist?("THIRD-PARTY.md")
  end

  test do
    assert_match "gp #{version}", shell_output("#{bin}/gp --version")
  end
end
