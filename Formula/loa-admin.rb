# Written by loaapp/loa-edge-services' release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class LoaAdmin < Formula
  desc "Loa's operators' command line: tenants, apps, identity and billing"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.8.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.8.0/loa-admin-v0.8.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "6db3327036ebda1d218dddd08f8f836c88aae0e712a5493fefb4b64ff6d85868"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.8.0/loa-admin-v0.8.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "51f255ea380cdc2afcedfdb52549b75a5558f32cb822dad18693523983cd091a"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/loa-v0.8.0/loa-admin-v0.8.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "6da490742cb521ea261500e754c98da881582591f6d77876a17ff306519c3d4e"
    end
  end

  def install
    bin.install "loa-admin"
  end

  test do
    assert_match "v0.8.0", shell_output("#{bin}/loa-admin --version")
  end
end
