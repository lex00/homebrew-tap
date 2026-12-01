class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.11/gp-aarch64-apple-darwin.tar.gz"
      sha256 "5fb1d13ab7cae701bc03f77557cdc66bd39fd7aa0718ca8ed9e96c41819acca1"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.11/gp-x86_64-apple-darwin.tar.gz"
      sha256 "99e211103d37f430f503d880e30737e247cd01cd413e84dcaf2a55bbfecf6f65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.11/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d14115e54dcc6118f70af065698c9b997b896df811e03814486e0a4430f87c5f"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.11/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4cfa31f5e399855f6fb82e48e5203e89632dec072c90176f13ed5fff793a03f2"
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
