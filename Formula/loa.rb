# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: sign-in, keys, tokens, usage, sandboxes and Circles"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.10.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.0/loa-v0.10.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "72cf13f5eefcff2e88c908e31c1d08124c2d233d8ff653b578c1f6630cf2d90d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.0/loa-v0.10.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "20d02e0ee9161ccfa8eb45d257edcc8e3cc2027072487e4de33d8ea8adc2045b"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.0/loa-v0.10.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "69fc334e1e82ad2fc1f53a28132635cb4f2a5b6673dde9df45b8e7380055bc52"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.10.0", shell_output("#{bin}/loa --version")
  end
end
