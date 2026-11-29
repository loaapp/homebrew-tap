# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: sign-in, keys, tokens, usage, sandboxes and Circles"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.7.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.7.0/loa-v0.7.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "f045707daed3ff90eec82413aba108914a5a1ea5018e9062a535fc0d161889fd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.7.0/loa-v0.7.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "11405221e5d34bb7dfa087ace4d2acd7cb51aefffbbb23aaaa52a370033aa59b"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.7.0/loa-v0.7.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "e245cca27a24a63a05c2ebfe3d1274d3a58f841657e78bcfd8da9e9df65623e2"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.7.0", shell_output("#{bin}/loa --version")
  end
end
