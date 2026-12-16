# Written by loaapp/arbor's release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Arbor < Formula
  desc "Durable, event-sourced runtime for trees of actors"
  homepage "https://github.com/loaapp/arbor"
  version "0.2.8"
  license :cannot_represent

  # the node type-checks an app with tsc, which it looks for on PATH and in
  # Homebrew's bin; without it every build skips the check (typecheck/skipped)
  depends_on "typescript"

  on_macos do
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.8/arbor-v0.2.8-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "37877010436f9c55e7a8333fd7adb86ab329fdb98f5a45b6495fa6ea1d28a808"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.8/arbor-v0.2.8-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "b4266bd13a4ce05983806d067ca38eba92218d88d3775b9e1a34ee41588e3d04"
    end
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.8/arbor-v0.2.8-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "42cd58914330cebeecd71a057b4616b55689381d3e5e95aa14b764787319709c"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "v0.2.8", shell_output("#{bin}/arbor --version")
    # a new app builds with the type check made, and a type error fails it
    system bin/"arbor", "init", "--name", "tapcheck", "--dir", testpath/"app"
    cd testpath/"app" do
      refute_match "typecheck/skipped", shell_output("#{bin}/arbor build --json")
      (testpath/"app/app.ts").append_lines 'const x: number = "no";'
      assert_match "TS2322", shell_output("#{bin}/arbor build --json 2>&1", 2)
    end
  end
end
