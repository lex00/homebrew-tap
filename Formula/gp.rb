class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.17/gp-aarch64-apple-darwin.tar.gz"
      sha256 "08bad0eecdf62f7a8385d2a83826e7ad621019be8734c5afb1dc4099b4a53f19"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.17/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4974464c1cd0d7ae4b1fa59e82a1022b6da83db0ce22a9e07a6b0c36880e8d73"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.17/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "201ee8701f5d5d245282fa40b59f545c8397ef4966a09dc0e78b5d77124bbde1"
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
