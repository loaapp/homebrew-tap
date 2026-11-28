# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line for customers and agents: tokens, usage, sandboxes"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.5.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.5.1/loa-v0.5.1-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "40aca0628fbecf9fb9f7949f4d9d7621b50083b726f227def0c393f976e2370b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.5.1/loa-v0.5.1-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "74d988923a169162573c6908b36520c1af509cb1ff1e372f7f93482519ac169d"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.5.1/loa-v0.5.1-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "4c0559f94d3a595c2f6ea74c8468784e988329503ac37ebfad2f4e646277fb96"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.5.1", shell_output("#{bin}/loa --version")
  end
end
