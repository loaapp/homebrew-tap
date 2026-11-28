# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.6.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.6.1/loa-admin-v0.6.1-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "50c536348c8df367d35fc2b48943671f18ebdd262cdb267692dfc12425359f83"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.6.1/loa-admin-v0.6.1-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "3c18449f39d7250b597f8a6d4ea5b55ee106c7199ca531906349f8a07e19105d"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.6.1/loa-admin-v0.6.1-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "fa17a812b3d4829b3fea2fbba18f5c018844c4f316d669e8078abc17e1905f93"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.6.1", shell_output("#{bin}/loa-admin --version")
  end
end
