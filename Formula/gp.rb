class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.28"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.28/gp-aarch64-apple-darwin.tar.gz"
      sha256 "f106bc34b78657917664096a96d1b16fce8a52cea096cdb71534cda77161912b"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.28/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2a884d1e72ae071c05dfce8ac07d9dfcd93d2c0ccec3a82218eea772b5529788"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.28/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c95c6421f550340259e0fbb115789cdda4c3affd823bfa86f61f0d6f02dd632"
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
