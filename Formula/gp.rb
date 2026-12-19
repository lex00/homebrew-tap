class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.24"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.24/gp-aarch64-apple-darwin.tar.gz"
      sha256 "f65e8cb6a0d3baecb2f391232024e961db6d5b645abf89b6b1d4d11d1fa7a759"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.24/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f70c76ebacc09200667c458a2d0d889e5eca9e369716e4bc711c9e3f838b14d9"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.24/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03751bf41752c153612b7094d1893b578388bf9d75a547232e8e197c09bff3cb"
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
