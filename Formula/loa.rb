# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: sign-in, keys, tokens, usage, sandboxes and Circles"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.8.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.8.0/loa-v0.8.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "c1338224951d669db43f78050b9d3cea2d4256024cdc2aac30afaf5888fe2656"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.8.0/loa-v0.8.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "9e89989b807a8b91771d2b6a4b983ea9b889b40df89f9307f88a4a8148f292fe"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.8.0/loa-v0.8.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "eb2fa18e959057b71325ad2e67c037f650dee37f7601a9f7da2c9e78228004a1"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.8.0", shell_output("#{bin}/loa --version")
  end
end
