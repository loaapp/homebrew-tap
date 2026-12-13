# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.13.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.13.1/loa-admin-v0.13.1-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "ce622027c8210d28b1a770f7b41e00e0291a6a5fb130f8ecc6e0cfebb42dc04c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.13.1/loa-admin-v0.13.1-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "2796c7b6aab28100f358552b205c405d67da24c6028519ffac4e40d1d30f5ba6"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.13.1/loa-admin-v0.13.1-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "4978aacf973b8a207da016977f97fb491728e4ef0b189f330d95b31c25c220e9"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.13.1", shell_output("#{bin}/loa-admin --version")
  end
end
