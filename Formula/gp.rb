class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.26"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.26/gp-aarch64-apple-darwin.tar.gz"
      sha256 "7e5b893e949454fc0de98115dd196e1e7160ab30f7ee54f5fbd491d16ff886ba"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.26/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11d8dc97e2861c829093e010f5bf8f34254cc0949f7b40947079818dc977c6bc"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.26/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f65f0ced973eeb61221b38c78bb3f176cbbcc791810f3babfa4ae8d3a3311ec"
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
