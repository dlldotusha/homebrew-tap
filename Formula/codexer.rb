class Codexer < Formula
  desc "Manage Codex CLI accounts from the terminal"
  homepage "https://github.com/dlldotusha/codexer"
  version "0.0.0"
  revision 1
  license "AGPL-3.0-only"

  on_macos do
    on_intel do
      url "https://github.com/dlldotusha/codexer/releases/download/v0%238a8cb6c/codexer-macos-amd64.tar.gz"
      sha256 "9c50f0a9270176705920210d51076d68f8c718b5fda4722fc18b576309adfc29"
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/dlldotusha/codexer/releases/download/v0%238a8cb6c/codexer-macos-arm64.tar.gz"
      sha256 "4e40de21d6aa36db772c0476ecc60f4211c0e7dbe7c378d6c9128abfce401511"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dlldotusha/codexer/releases/download/v0%238a8cb6c/codexer-linux-amd64-musl.tar.gz"
      sha256 "35f3fc97769601a97db08e8d9fcb4ba12ec6c3bf325de02df02e63ac083f2c31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlldotusha/codexer/releases/download/v0%238a8cb6c/codexer-linux-arm64-musl.tar.gz"
      sha256 "b7ab4095701e0f3e1511836f5762a6e5f0e4e4f39a237247bf289ee964526ef2"
    end
  end

  def install
    bin.install "codexer"
    doc.install "LICENSE"
  end

  test do
    assert_match "codexer", shell_output("#{bin}/codexer --help")
  end
end
