class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.33"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.33/gp-aarch64-apple-darwin.tar.gz"
      sha256 "8cded7eb0c4cf9b24cf549a0bfac6ab4baf1191704b96e660d38ef051d15e296"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.33/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b4a981ba75d97deb4cdd59482155094ae9836c9abf37b8523e3bc81056257094"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.33/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8fc95d360a1641f456a06c6e978fc4efb9dfe3e8a86db5719c27dea66c9738a"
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
