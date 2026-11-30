# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: sign-in, keys, tokens, usage, sandboxes and Circles"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.10.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.2/loa-v0.10.2-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "24ea585a66bbc5af41c9835965eba490cec06b123150126a90318aa0671fad30"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.2/loa-v0.10.2-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "28a598d7a6add4ec887566bc20cc5238382a7c3410cd5a96cf9d6e5242b023a5"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.2/loa-v0.10.2-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "4ca7e131d2a43fba7939849dd284deba02b1d6f7f418b0fb2c8c73bdf6d45816"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.10.2", shell_output("#{bin}/loa --version")
  end
end
