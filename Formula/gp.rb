class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.39"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.39/gp-aarch64-apple-darwin.tar.gz"
      sha256 "6dd48f6c5f89acda232a9d9e49915ba920beb14f38fac648de406859eecf07bb"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.39/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99fb335ae58003cf87e494ed977a404b9c17e6f8adcdc62050d11d4be889ea78"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.39/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3da3f25c59164f6827288f280a55c79e678151753d03479b5b9634606d43728"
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
