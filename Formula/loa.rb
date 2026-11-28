# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: sign-in, keys, tokens, usage, sandboxes and Circles"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.6.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.6.0/loa-v0.6.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "75fd4a4890c0fbd4a33745bd364c27a077bb4a1500cb9af118cb9fef1d82ddd0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.6.0/loa-v0.6.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "ac52a2d3294d034c19a00e2731e4e87cea0c623ddf80ebf03302d12f60641b70"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.6.0/loa-v0.6.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "8a34b6bd1dcf1f08232d6782bddaf14a083b067aa7260072b6bb5f4124a39087"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.6.0", shell_output("#{bin}/loa --version")
  end
end
