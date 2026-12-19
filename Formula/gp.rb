class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.22"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.22/gp-aarch64-apple-darwin.tar.gz"
      sha256 "90e9b3b6f103b26af52ce45423b2eefcb56e34ef0c163250b2e01516b0b157ac"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.22/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "922b4209cced3cf71f21a80935822a4f3464bc98e9bff715e082fe15e575a14a"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.22/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "87d08a70f1ef92292ab5679db0d2d18a6c6b6eb3d52c4eeb799dece1ba6ccd2f"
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
