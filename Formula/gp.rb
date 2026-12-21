class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.38"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.38/gp-aarch64-apple-darwin.tar.gz"
      sha256 "7f888b1352680993467b040b5f6929bd1f480566881f3e7cba1064458f3e6d1d"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.38/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dd68bb30c4088a7cf1f8dd6902e83cc93acdfec3f97114f3fa4ea0caa8c1023f"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.38/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4791d28e20ed1b03789ad8704af743b8cf83c4b7795a6ae7a31dc4dfe180208c"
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
