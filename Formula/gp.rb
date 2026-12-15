class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.15/gp-aarch64-apple-darwin.tar.gz"
      sha256 "3034878029941e951c309651398becf6d9b85039f52501e2e8f399be88a3ab84"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.15/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0e6a43812902c92b097feec0eb7c36a6ba0990c88c8ab955fc42d27bcb83985"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.15/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28f27c4abe352dd72dabec6793535b4b4e018b03250c398f4f7c3c10558a89b4"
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
