class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.29"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.29/gp-aarch64-apple-darwin.tar.gz"
      sha256 "6fce3faf448629388cb181e72ed648801bf7db03e9bcac4621efe5a1ff26b5e0"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.29/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f635ff867460c7748dce3f4b4143bad161316e70feca014e1becc9b615e302f4"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.29/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b563aa25a18b9489bbd97a82d6b3c7040d05350b09768f553ba9360bd3eef478"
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
