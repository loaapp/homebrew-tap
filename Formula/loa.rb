# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: tokens, usage, sandboxes"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.5.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.5.0/loa-v0.5.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "08ebde0bcbaef8524df8f0ec0a61cfa76c1a34ca049559fb545b958297c54b37"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.5.0/loa-v0.5.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "45f7a1d2c79cde3f4a8be98163347718a83ec19da5b30ed55b817b86afc34759"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.5.0/loa-v0.5.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "6f11697c863e70c02f9c27d97f9d2e3c320abe11e06673a39bd9a511b78ec170"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.5.0", shell_output("#{bin}/loa --version")
  end
end
