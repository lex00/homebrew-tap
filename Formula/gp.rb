class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.37"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.37/gp-aarch64-apple-darwin.tar.gz"
      sha256 "5ead9ee4974ebfa3f035609e524eb404112d1f790376fa92c4e7ba1ca38f93dc"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.37/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c18416d999512ff5c6da0edaed2bf1716cd1cda3b4c9e3f42f5ec6d013850b3a"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.37/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cde1a5cd7f50438116171fa76d607b43bb2b56840354965870e6b43454f4e828"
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
