class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.36"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.36/gp-aarch64-apple-darwin.tar.gz"
      sha256 "437e0e5421205129090645b211426f3dfdc25e9f5dc6810bc8b0324c9b6fd1a7"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.36/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6d30fd1b58ac97ce13b9a8f979d0e4382330f45ef0eb6e42da89f3c40376513a"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.36/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e4a3ef9e8ca362ca2cdaaccde1702d803e05f6171ab8802100f4934ab6dc1e2a"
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
