# Written by loaapp/loa-edge-services' release (scripts/tap-formula-loa.sh): not edited by hand.
require_relative "../lib/private_release"

class Loa < Formula
  desc "Loa's command line: tenants, apps, identity, usage and sandboxes"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.3.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.3.0/loa-v0.3.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "a6eead3bd8ea234ecc6df5c703ab3ffb1a4ca9cea262386cc7cd1f8ea60c5b91"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.3.0/loa-v0.3.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "6e62a3dc19d84c587cbfb049e618de3bd31102df786e3cbcd0ffdd251066f0d0"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.3.0/loa-v0.3.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "5576c2ea2e87432f29064d09025021a5a59175217f8902aa7ba23c218cdff044"
    end
  end

  def install
    bin.install "loa"
  end

  test do
    assert_match "v0.3.0", shell_output("#{bin}/loa --version")
  end
end
