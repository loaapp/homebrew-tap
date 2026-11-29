# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: sign-in, keys, tokens, usage, sandboxes and Circles"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.9.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.9.0/loa-v0.9.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "0ff1d2ce75b3206ce5826ba6f4c5a82c300f66e97a7721c3006f388602ab958b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.9.0/loa-v0.9.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "a409b2c750767f524075fd6d68f2d105ae327e91df9a3d8058c74f7854e5438d"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.9.0/loa-v0.9.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "21e3dcab254b24a22ffca45174360379955336d288a0cac74080d534efdb4041"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.9.0", shell_output("#{bin}/loa --version")
  end
end
