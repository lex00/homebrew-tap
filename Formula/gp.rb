class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.21"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.21/gp-aarch64-apple-darwin.tar.gz"
      sha256 "e19df6e113e46285cc25f965fdca252f8bf99c90e65f9ba31ae1006187d5ab24"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.21/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6e997d7d80eda6d87abc1a37bc49885594726a45e1724ddb85a1785f69e8f06c"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.21/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ed4cdb6aadbfc583aee3e9b1db5965836e6e9b984403ad7548b10699f20a523"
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
