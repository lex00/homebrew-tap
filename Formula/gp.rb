class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.25"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.25/gp-aarch64-apple-darwin.tar.gz"
      sha256 "6cf28f188e35dcf29d564d8ae0833b9f8186c701675a6d86cbdb46782d25b6a3"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.25/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ecdabd4969fa632d03195699065d58be68f73c889a56603ea3355ab48f73b5c"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.25/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "538e8deac12ed13e869188268ffadee132e95ad3416592b0a536a915164957ab"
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
