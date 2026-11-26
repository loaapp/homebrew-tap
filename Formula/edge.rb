# Written by loaapp/loa-edge-services' release (scripts/tap-formula-edge.sh): not edited by hand.
require_relative "../lib/private_release"

class Edge < Formula
  desc "Operator CLI for Loa Edge Services"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/edge-v0.1.0/edge-v0.1.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "8e0ade6c609b240c9489d35fb1bd78b38147c9bcb3b656c4274eb6647877b23e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/edge-v0.1.0/edge-v0.1.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "830927ed62da575dbfdddf77b379d72eb83606401c16def10ac76260c9b75b8e"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/edge-v0.1.0/edge-v0.1.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "9dcac296521bf844828b75bb1251225564b4ed5133dc9e59af8ba3b10bfdd016"
    end
  end

  def install
    bin.install "edge"
  end

  test do
    assert_match "v0.1.0", shell_output("#{bin}/edge --version")
  end
end
