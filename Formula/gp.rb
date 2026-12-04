class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.12/gp-aarch64-apple-darwin.tar.gz"
      sha256 "ab1bc6b71f8019c1ddb0323c2bf8879c5b5de3f2ed1944d2cb09e047012b556a"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.12/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "32a26c16fb1f8ad7c86ed77a6bd315fdab30257be7f5ab855468a88066e511fb"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.12/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9dcc68001da3af42af3770798e388f7c3bbc50bd04a8f6924102b8d5d265228"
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
