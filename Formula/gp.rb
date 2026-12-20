class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.32"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.32/gp-aarch64-apple-darwin.tar.gz"
      sha256 "c7c5de4b76b01e3c85cf05fabd2b2bd215d2e8613cfd49c815391ad522d2225e"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.32/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "155d65965a483bbc2eb518abb1b5b9c0bdbc47400cf5d156c985bc1f68e53b5f"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.32/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "709b9be8ec904ade19a70989367b93c965c3b296438fdee647286efae26ac955"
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
