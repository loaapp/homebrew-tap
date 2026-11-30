# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: sign-in, keys, tokens, usage, sandboxes and Circles"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.10.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.1/loa-v0.10.1-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "e59e3aee0172a76fdb86a7c66f05f13419768c447eee563e32200683223d8095"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.1/loa-v0.10.1-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "7722b65c52e6e63d8cf9134a4c41cb2fd358ad56ad4a93615a36453c20f98776"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.10.1/loa-v0.10.1-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "4df895905aeb9a70b37f7b648bcf41f8f15b1c25d53f98a123644c1becc6f672"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.10.1", shell_output("#{bin}/loa --version")
  end
end
