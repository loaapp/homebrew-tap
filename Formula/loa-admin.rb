# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.10.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.1/loa-admin-v0.10.1-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "5467821a4adea17b8304fd49201e949cb8fada9b314c1f4b70d78e732cd07956"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.1/loa-admin-v0.10.1-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "31912ff06db38d7d52c9c1ee7233a402f41723ac2d08d0068d66ff8712b2121b"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.1/loa-admin-v0.10.1-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "cddffb2a28e156796830a27b6995a9486533c3aa21b53cdf565ac8a2419b058d"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.10.1", shell_output("#{bin}/loa-admin --version")
  end
end
