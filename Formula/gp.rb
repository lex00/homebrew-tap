class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.40"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.40/gp-aarch64-apple-darwin.tar.gz"
      sha256 "d12547b94de5b2ee51cc00df6e99486c5f1b88bde50af7028cf84b12f52ac557"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.40/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c610d6bffab1778bf63497822197935266d541ad4a2109dcae7426d28edbd974"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.40/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "63771565240fb006c0e1e7b1df6fefa838449b455187558e238b53a14007c8c4"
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
