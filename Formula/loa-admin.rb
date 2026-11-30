# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.10.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.2/loa-admin-v0.10.2-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "1070b6cc79e1bdb391ad8f8c633d22a12c1e48304187a38dab66df09dfc109a7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.2/loa-admin-v0.10.2-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "092ffd8fb7fb804751cdb83ebb56bb696e12c79f6e372237f040c12de8c26921"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.2/loa-admin-v0.10.2-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "9110d2b9f7e98ad92808190cd17390eb788568d90166735b4a1ac601f6a3ca64"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.10.2", shell_output("#{bin}/loa-admin --version")
  end
end
