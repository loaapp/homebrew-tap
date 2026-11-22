# Written by loaapp/arbor's release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Arbor < Formula
  desc "Durable, event-sourced runtime for trees of actors"
  homepage "https://github.com/loaapp/arbor"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.0/arbor-v0.2.0-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "af496bbf136a9e1b1e0bc743fb1474d87bb8402431f612548d580ee36932b697"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.0/arbor-v0.2.0-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "aa41876ba4059244e7c672dc91f138e0631a3b955719d57ffe0ba09eb5ce6624"
    end
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.0/arbor-v0.2.0-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "17654aef0265c6a8ccbdbe8d4f58c82ff1a28ea7fc90fda5690ac4799c85ee68"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "v0.2.0", shell_output("#{bin}/arbor --version")
  end
end
