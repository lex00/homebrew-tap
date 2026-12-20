class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.35"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.35/gp-aarch64-apple-darwin.tar.gz"
      sha256 "b2529f45e73236b316daf179b249da70ff3df348c508709fe37bf136ff88c854"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.35/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb2656e293589e2782f5848178275f784e58edd73dbb76bd30065d097602ac7c"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.35/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ef6d9c2f5320b13a8ceaa0e29eef71ae83c977a8c39559801de2b1af6e982c4"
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
