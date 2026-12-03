# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.12.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.12.0/loa-admin-v0.12.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "0a2faf5847b69607e2b58ea05b26de58a237294a70b12a31af4e9e88e7152dc0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.12.0/loa-admin-v0.12.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "31ef0ab2e3b66892b7130847dbfdf1a6283934315994463fc0eb847e90688186"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.12.0/loa-admin-v0.12.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "866f65ef6be16b4d5b38fea053f0b2a1567a63a769f4f4b55923439b011ee975"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.12.0", shell_output("#{bin}/loa-admin --version")
  end
end
