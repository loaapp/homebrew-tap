# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: tokens, usage, sandboxes"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.4.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.4.1/loa-v0.4.1-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "cbab2e301cfc97cf909c99ebd5cd3de53fd571a4ec8e3d2c97ec1bdd6ef464bf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.4.1/loa-v0.4.1-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "f1eee28d5beace68cd98e557c1110fe815e4d68e7ad97e79cda6ff883a28cc4d"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.4.1/loa-v0.4.1-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "a582c3ff81db79236e5f4450e5244a0177e7e8a91f66e649a511af2e89f7dbc9"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.4.1", shell_output("#{bin}/loa --version")
  end
end
