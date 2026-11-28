# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.4.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.4.1/loa-admin-v0.4.1-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "86185a11d04939eccfd7326fd8ab3b7a8085a701c99f23da19b6cc23f4b68a18"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.4.1/loa-admin-v0.4.1-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "d7101035b00aa395a1e523214fe88cce025f14a9f97509fe560a847674b56fe9"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.4.1/loa-admin-v0.4.1-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "fb7ccd1fc53780c6f24e27e51a6709c02895dbfafc3933b1a7e3829e9c854619"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.4.1", shell_output("#{bin}/loa-admin --version")
  end
end
