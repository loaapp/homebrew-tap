# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: sign-in, keys, tokens, usage, sandboxes and Circles"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.12.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.12.0/loa-v0.12.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "59f87cf4ce18d2ffae6a4dfe72c3fc2e38fe8ed1dc31a88fb9ee08150c5f4d94"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.12.0/loa-v0.12.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "034009ce2112b27797804879a1dc08c0a0e2f6cbd883f26e5729d34fd70edc2e"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.12.0/loa-v0.12.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "999d48a4f47b8c7b3ddd966f0565760cd0a1e4032af58e48e52f62aac21169cd"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.12.0", shell_output("#{bin}/loa --version")
  end
end
