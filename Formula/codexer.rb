class Codexer < Formula
  desc "Manage Codex CLI accounts from the terminal"
  homepage "https://github.com/dlldotusha/codexer"
  version "0.0.0"
  license "AGPL-3.0-only"

  on_macos do
    on_intel do
      url "https://github.com/dlldotusha/codexer/releases/download/v0%23c1da31c/codexer-macos-amd64.tar.gz"
      sha256 "94929bcf9e125b50dc4130120a3d2c9d6c5440380004cab001b544747f0dd151"
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/dlldotusha/codexer/releases/download/v0%23c1da31c/codexer-macos-arm64.tar.gz"
      sha256 "d91ee80167d825fa2a4249c973066b954e68b52adfd07a8348ed82eb10e5e878"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dlldotusha/codexer/releases/download/v0%23c1da31c/codexer-linux-amd64-musl.tar.gz"
      sha256 "d08f8443bb1b62b13f92e7e9d1a4f6a8aad67b3e4ab56f0b8ce56231afa693f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlldotusha/codexer/releases/download/v0%23c1da31c/codexer-linux-arm64-musl.tar.gz"
      sha256 "c34c33226a6822c4b5f026d3a5f5efeadfcf46bbb3db51c40abd6fe090cea3c1"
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
