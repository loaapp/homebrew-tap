# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.10.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.0/loa-admin-v0.10.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "72c840aaba1232ea5cd2ae27d887d1ea65a18242cc9c92c970bed49d540122b2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.0/loa-admin-v0.10.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "61da4f0ab45c9361aa8f77c5defccaedd8855f28f2974979620a11ffe91358cd"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.0/loa-admin-v0.10.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "96bdaf2185346f11fdcde005d9726215f9b78e5729ea0b5b3c47881728eeae37"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.10.0", shell_output("#{bin}/loa-admin --version")
  end
end
