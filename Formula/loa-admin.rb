# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.5.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.5.1/loa-admin-v0.5.1-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "1a870d367a96636ff92c41cb33d152071c50465be88f9b58b073676f5e4335e4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.5.1/loa-admin-v0.5.1-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "286f1469a5eb87540b44f4955cd508b51098ec80762a9f010d19a4574e3b9ae7"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.5.1/loa-admin-v0.5.1-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "fad29a203479bcbb4d7e348294ab6872f89fdff5401e3b951553024a6dddd8df"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.5.1", shell_output("#{bin}/loa-admin --version")
  end
end
