class Gp < Formula
  desc "Game Printer tool: port old games, make themes and new games, play in a browser"
  homepage "https://lex00.github.io/gameprinter/"
  version "0.1.27"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.27/gp-aarch64-apple-darwin.tar.gz"
      sha256 "44731edc2ef5091ca1bb3b5bd81e82760bda10f6ef6acba2dd68a142dff7b16f"
    end
    # No Intel Mac build: build gp from source there.
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.27/gp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "773923d9bac627d8db9fd31659fee470949491ccff04bd0872b9e2aca20fd58d"
    end
    on_intel do
      url "https://github.com/lex00/gameprinter/releases/download/v0.1.27/gp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ca5ca19b97ee8c4375178fcf34370c51186d06d182b823f067e2220d1215e3f"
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
