# Written by loaapp/arbor's release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Arbor < Formula
  desc "Durable, event-sourced runtime for trees of actors"
  homepage "https://github.com/loaapp/arbor"
  version "0.2.13"
  license :cannot_represent

  # the node type-checks an app with tsc, which it looks for on PATH and in
  # Homebrew's bin; without it every build skips the check (typecheck/skipped)
  depends_on "typescript"

  on_macos do
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.13/arbor-v0.2.13-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "0a550c9028ebbab01ada6acf929957848d72d25358364522b4dd6e2c25924e51"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.13/arbor-v0.2.13-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "608ab78ac4a54cacd6df420c39e201263ed20c426233a45ce8aac95c3d5bff70"
    end
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.13/arbor-v0.2.13-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "2583e464af250e39459ef0aefdcda25232ecc4e19a495a4611897539e5fbc7bb"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "v0.2.13", shell_output("#{bin}/arbor --version")
    # a new app builds with the type check made, and a type error fails it
    system bin/"arbor", "init", "--name", "tapcheck", "--dir", testpath/"app"
    cd testpath/"app" do
      refute_match "typecheck/skipped", shell_output("#{bin}/arbor build --json")
      (testpath/"app/app.ts").append_lines 'const x: number = "no";'
      assert_match "TS2322", shell_output("#{bin}/arbor build --json 2>&1", 2)
    end
  end
end
