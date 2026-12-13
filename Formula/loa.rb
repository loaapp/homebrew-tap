# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: sign-in, keys, tokens, usage, sandboxes and Circles"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.13.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.13.1/loa-v0.13.1-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "b577934b44023ac0e076434f79d5636d5e74d94f1fa5ccf0bf8065d79ad6fc5a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.13.1/loa-v0.13.1-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "ab01114f6e262473cef734aa43141b39eb83858cd35c436284bcb817031239a1"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.13.1/loa-v0.13.1-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "c7220f2ddf031bfcc28ac33fda82a51c4eb9c7916a785769a3d6b6560c0bd6de"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.13.1", shell_output("#{bin}/loa --version")
  end
end
