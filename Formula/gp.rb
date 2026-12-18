class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.20"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.20/gp-aarch64-apple-darwin.tar.gz"
      sha256 "ec2e432a93ccb948d350302f5d9155f8059c15934838663610a8b98507112ea8"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.20/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "93e4fd7c75369a1fa04e9ecacb1dcd3fa7a7d280ee0933594a5219cb5c31c065"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.20/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "40718d6b3d50cf17e9a402de4c0ee48d539c57f1354e3659fcfe330a6a6d57f5"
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
