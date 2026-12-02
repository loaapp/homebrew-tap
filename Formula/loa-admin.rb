# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.11.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.11.0/loa-admin-v0.11.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "e57b7ac7930399bd4b82b4027cbfee8fe72cf5f3a610b73d6b6776bf21527ff6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.11.0/loa-admin-v0.11.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "bab7854f491d829ce2f9feee0f3d227a6c8f5e2d89e19bf249ea8fd0d8db4cc0"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.11.0/loa-admin-v0.11.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "820d7ac4e4b7230414d255501b2b6a635d790d8bdd9fc7b61d7e1dde39a3fce2"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.11.0", shell_output("#{bin}/loa-admin --version")
  end
end
