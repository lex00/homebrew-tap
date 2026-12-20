class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.30"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.30/gp-aarch64-apple-darwin.tar.gz"
      sha256 "c1b7e2185de4b9f0cd849b784fe86a52e274672debc9734e1c6af6acb7bb6ad5"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.30/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "75aa8152769e1249a79fa97fca45a33e112cac3bd566a500a903f9406ca015ac"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.30/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c7c22d37d78054209216e92f873fc798fcfedaf5962bb4391b925f75ca3ae42"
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
