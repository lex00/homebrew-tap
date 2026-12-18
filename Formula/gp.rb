class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.18/gp-aarch64-apple-darwin.tar.gz"
      sha256 "7c324b39c7a1331bf7cbcfc3d01e38d73ae6bb83eb989d1e883cc8af418be971"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.18/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f91667d84cf2ff66666fc15888585207c5a4020c8fd29d629750adb88d46340"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.18/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e405efe21dcc6446cc11da73098be498861971f1176d366cb12533c08c71c898"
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
