# Written by loaapp/arbor's release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Arbor < Formula
  desc "Durable, event-sourced runtime for trees of actors"
  homepage "https://github.com/loaapp/arbor"
  version "0.2.10"
  license :cannot_represent

  # the node type-checks an app with tsc, which it looks for on PATH and in
  # Homebrew's bin; without it every build skips the check (typecheck/skipped)
  depends_on "typescript"

  on_macos do
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.10/arbor-v0.2.10-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "ccb957afea90d082854507578c81722a93233a03f1956bb491afea72e02835d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.10/arbor-v0.2.10-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "78fb4289583111de27c95be894f53d5fee3f1d9c10fd175bc351e03f3e3086dc"
    end
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.10/arbor-v0.2.10-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "e3f36edb68d24a3a973f47c29ca3e68f23aadf9993e9ad31bebe6b9edcc7c2e8"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "v0.2.10", shell_output("#{bin}/arbor --version")
    # a new app builds with the type check made, and a type error fails it
    system bin/"arbor", "init", "--name", "tapcheck", "--dir", testpath/"app"
    cd testpath/"app" do
      refute_match "typecheck/skipped", shell_output("#{bin}/arbor build --json")
      (testpath/"app/app.ts").append_lines 'const x: number = "no";'
      assert_match "TS2322", shell_output("#{bin}/arbor build --json 2>&1", 2)
    end
  end
end
