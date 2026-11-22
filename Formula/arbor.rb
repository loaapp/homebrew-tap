# Written by loaapp/arbor's release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Arbor < Formula
  desc "Durable, event-sourced runtime for trees of actors"
  homepage "https://github.com/loaapp/arbor"
  version "0.2.2"
  license :cannot_represent

  # the node type-checks an app with tsc, which it looks for on PATH and in
  # Homebrew's bin; without it every build skips the check (typecheck/skipped)
  depends_on "typescript"

  on_macos do
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.2/arbor-v0.2.2-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "fa2c07ca1423f0c7adcf59e63f7f32b46130d51bcf7b37089206e2086bbeff1c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.2/arbor-v0.2.2-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "216edf51738159924d74eb432c459f5e719553556bb2d56a77d7764367dea7a5"
    end
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.2/arbor-v0.2.2-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "b2f11897331460cad607af1f4fe30b17958223164ac2f752f1f4fae3eb079133"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "v0.2.2", shell_output("#{bin}/arbor --version")
    # a new app builds with the type check made, and a type error fails it
    system bin/"arbor", "init", "--name", "tapcheck", "--dir", testpath/"app"
    cd testpath/"app" do
      refute_match "typecheck/skipped", shell_output("#{bin}/arbor build --json")
      (testpath/"app/app.ts").append_lines 'const x: number = "no";'
      assert_match "TS2322", shell_output("#{bin}/arbor build --json 2>&1", 2)
    end
  end
end
