class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.13"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.13/gp-aarch64-apple-darwin.tar.gz"
      sha256 "033cd67a3f274c3b71368c4dd62cf0dde4ce8bf39618c233be14652125f6cd92"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.13/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "62c791ed6428367cc5e6f89014d90e5334d3015a5629509c3220f97115546fc9"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.13/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be3abcef8cba94277bc0245151bb975425f679d9ac1a2cf0c564f7068c381433"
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
