# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.9.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.9.0/loa-admin-v0.9.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "86e776b5f1bac2b1d2bc0e89c3f3149e0a3ea467b8ca9c76cb2e19017db7a146"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.9.0/loa-admin-v0.9.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "2ea7da3fe50bfe75bbd0663e0669d2809fefa1f55e91f15191e0372ee964ce97"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.9.0/loa-admin-v0.9.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "ea04ce3f88bb78311d7edf769c68d664673c9efa9cde36d958351c98056a93b8"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.9.0", shell_output("#{bin}/loa-admin --version")
  end
end
