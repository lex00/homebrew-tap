class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.31"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.31/gp-aarch64-apple-darwin.tar.gz"
      sha256 "b753921f395adcea2b3c651a39983b417bdc519ef034c09c558483ef5f61fe2b"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.31/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ee48cf8c47b50ea0fe266e183031add60b15ea66e415ad453c0c6c8a81b3517f"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.31/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77e3c827f2c3081877450fb0c92ff39a58f858dcbae32554a5ec9579a3ac14cb"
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
