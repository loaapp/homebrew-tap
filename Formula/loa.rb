# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: sign-in, keys, tokens, usage, sandboxes and Circles"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.13.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.13.0/loa-v0.13.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "92840e21aafd0bf31a9b91ce8dcdb69f634f748903f0b9f8a300a1f2a95cc002"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.13.0/loa-v0.13.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "85ec26f773730ccb83a403d0068192fd53e003140d1c720055f2df4dc2e8e1a8"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.13.0/loa-v0.13.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "303924ac7a4a878b78eb0d7ace46dfab4dc91eb6ca8a9b0ea9440ff77cec69dd"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.13.0", shell_output("#{bin}/loa --version")
  end
end
