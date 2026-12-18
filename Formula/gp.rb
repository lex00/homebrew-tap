class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.19"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.19/gp-aarch64-apple-darwin.tar.gz"
      sha256 "51cec3b71a34ad4e7df9b0f1ab811838c5fc8a318159fad3a222abac0af1fde2"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.19/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab941a39a83fb16298561398ab353b6a76cdcbeacf5764f22b4c859c1aa9e8a9"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.19/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "318ce8d8c045acecd41bf96d98b8e18e7e1935fd804d4c92ad6602df9e2185ac"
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
