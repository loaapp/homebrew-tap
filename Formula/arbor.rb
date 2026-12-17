# Written by loaapp/arbor's release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Arbor < Formula
  desc "Durable, event-sourced runtime for trees of actors"
  homepage "https://github.com/loaapp/arbor"
  version "0.2.11"
  license :cannot_represent

  # the node type-checks an app with tsc, which it looks for on PATH and in
  # Homebrew's bin; without it every build skips the check (typecheck/skipped)
  depends_on "typescript"

  on_macos do
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.11/arbor-v0.2.11-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "680a20edd2e0493c352e05c741e6124cc6e2ca4f6092b411e65428dbfc3ae73b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.11/arbor-v0.2.11-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "7308da9a6e440203124987bb0597efa2d1167c4416af0c440f32c93f0a9dd245"
    end
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.11/arbor-v0.2.11-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "fde27f4c1a1f9b70fb7bbb896cbc9f884284b64166a45a11486e310fb29a6d87"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "v0.2.11", shell_output("#{bin}/arbor --version")
    # a new app builds with the type check made, and a type error fails it
    system bin/"arbor", "init", "--name", "tapcheck", "--dir", testpath/"app"
    cd testpath/"app" do
      refute_match "typecheck/skipped", shell_output("#{bin}/arbor build --json")
      (testpath/"app/app.ts").append_lines 'const x: number = "no";'
      assert_match "TS2322", shell_output("#{bin}/arbor build --json 2>&1", 2)
    end
  end
end
