# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.6.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.6.0/loa-admin-v0.6.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "bd9cce04aac7d86650450fd2f7db4ce7fac1c453f9d5492adf72f40549ee6f2e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.6.0/loa-admin-v0.6.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "de5a087a30872ca10a7a93ed1ee024c812db911e2835821eb7bc24349203e26e"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.6.0/loa-admin-v0.6.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "1945153db6237412c13d96339a9bc8c18856ff14801ff2d8d9b206a1c7fd8c67"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.6.0", shell_output("#{bin}/loa-admin --version")
  end
end
