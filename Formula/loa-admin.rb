# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.7.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.7.0/loa-admin-v0.7.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "dfae02cd2600cb6559c4dc31a4cf3b5d1ac3a37c7a0d90acc8e719213e0b8510"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.7.0/loa-admin-v0.7.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "e735cf5c773a60b26e2ee1b19716b0b2d1636c262b568fe2724a73e3ebcf4bbb"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.7.0/loa-admin-v0.7.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "078b5d492196821116c2ed9adc507f5d7d8c98a98761b6fdc6f1edcb9323e8b2"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.7.0", shell_output("#{bin}/loa-admin --version")
  end
end
