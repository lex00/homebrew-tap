class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.14/gp-aarch64-apple-darwin.tar.gz"
      sha256 "0a626a19ec22651687238dc4ff32909912b81509a8311bd3cb98940e52cf163b"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.14/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f95d3b54afbdb7062bc81b1bde39b42bcf1b13b1368aff02331c84a814e3baf3"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.14/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e18771a3ae31ccb4b8d00a71f49bc08e44a63a4350098cb2b353c7cca604257"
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
