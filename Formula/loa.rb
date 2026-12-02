# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: sign-in, keys, tokens, usage, sandboxes and Circles"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.11.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.11.0/loa-v0.11.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "1c3ba26ed54f475edd150f40260e6b226db06d07b4cd8cd070498e07b4e1d5cf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.11.0/loa-v0.11.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "e0d5ed2ec84c061d376a7f6e178ea6a9f40c951f3af3d5f8281e3f74666346e9"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.11.0/loa-v0.11.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "2d484bdf33f715a9aaae431e3827d620be1ce6aa6f36aca14c69f013fb55bdca"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.11.0", shell_output("#{bin}/loa --version")
  end
end
