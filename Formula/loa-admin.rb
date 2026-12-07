# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.13.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.13.0/loa-admin-v0.13.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "68e0de064df5b26e8464f16d1f5695f5305a1822cddb4c0ff5e352adbab872b3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.13.0/loa-admin-v0.13.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "6e862ee2ce0dbf23698e241327403ce5b6a5ff1de46d077c44b324c4cafef36e"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.13.0/loa-admin-v0.13.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "78d39a4db2b61ac3bb864d8fef27b28ad22507dad31110ca72f0d1225a9953b9"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.13.0", shell_output("#{bin}/loa-admin --version")
  end
end
