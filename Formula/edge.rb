# Written by loaapp/loa-edge-services' release (scripts/tap-formula-edge.sh): not edited by hand.
require_relative "../lib/private_release"

class Edge < Formula
  desc "Operator CLI for Loa Edge Services"
  homepage "https://github.com/loaapp/loa-edge-services"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/edge-v0.2.0/edge-v0.2.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "1eda9562e955c9400275fa22c0f2cf82d98ae82113a01421549976a4b4309a0b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/loa-edge-services/releases/download/edge-v0.2.0/edge-v0.2.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "2bd1fd893fb0ed44f2fb9e0a76c22441a77fe80b2c06e4460fdef19d1f0647f7"
    end
    on_arm do
      url "https://github.com/loaapp/loa-edge-services/releases/download/edge-v0.2.0/edge-v0.2.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "993f4e0c2ed89d2ec83bedb6c9af9968c54429c6fcc02fd41f4878525349ce4d"
    end
  end

  def install
    bin.install "edge"
  end

  test do
    assert_match "v0.2.0", shell_output("#{bin}/edge --version")
  end
end
