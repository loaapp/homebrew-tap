# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: sign-in, keys, tokens, usage, sandboxes and Circles"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.6.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.6.1/loa-v0.6.1-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "92514b95970c3a4fcb3c7a035a0a01f55d042d36ca301ac9ef587ed566094dcc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.6.1/loa-v0.6.1-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "532ee1dd16f2e00d30a7038b5b7b3de724f4e2c50274ad01a2636889886603ae"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.6.1/loa-v0.6.1-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "aea9fb73f5e1276bcd4bd01a6aeb743b21409d71fd282be80f906a875b1adae1"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.6.1", shell_output("#{bin}/loa --version")
  end
end
