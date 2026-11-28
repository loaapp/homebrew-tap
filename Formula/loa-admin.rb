# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.5.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.5.0/loa-admin-v0.5.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "ce6adaf1324606d8dc4f0586803e0a29b4d5be060292b37bd9699c5d1b1465f1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.5.0/loa-admin-v0.5.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "af6a3b71e8319dcc63fe374c08c1fae816563216ef8cbf7f663669d8a09bdaa7"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.5.0/loa-admin-v0.5.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "a312a940a54a6429050c35b76c4da34367772203ee66e51a0a0bffc3d6afe651"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.5.0", shell_output("#{bin}/loa-admin --version")
  end
end
