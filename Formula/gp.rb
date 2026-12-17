class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.16/gp-aarch64-apple-darwin.tar.gz"
      sha256 "d3df0e98c344878f2799f1ad7aa9ec416ea7f1af5cd6f28467b62fa6bc37d1d3"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.16/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45db8bf36b45685b361b9e92b949b3227a6f63d5f3f164ede2c531f23b37c0da"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.16/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3aba73c5f81e55656de6638f9685f42e1a2f2bcc087394c730966b605875683"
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
