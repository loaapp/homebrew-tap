# Written by loaapp/arbor's release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Arbor < Formula
  desc "Durable, event-sourced runtime for trees of actors"
  homepage "https://github.com/loaapp/arbor"
  version "0.2.5"
  license :cannot_represent

  # the node type-checks an app with tsc, which it looks for on PATH and in
  # Homebrew's bin; without it every build skips the check (typecheck/skipped)
  depends_on "typescript"

  on_macos do
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.5/arbor-v0.2.5-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "6f20b5167dbf0c0041d95dda0adcd255585c59113ad16a037e45496ac0fcc4d6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.5/arbor-v0.2.5-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "b1fba55f91489d09c2ef082528799c27cf83a8ab24ac90a47f5909967cee1c79"
    end
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.5/arbor-v0.2.5-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "421dfc70499731abad6b58a313961fbac52acb379510845b23d54f10f162b61a"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "v0.2.5", shell_output("#{bin}/arbor --version")
    # a new app builds with the type check made, and a type error fails it
    system bin/"arbor", "init", "--name", "tapcheck", "--dir", testpath/"app"
    cd testpath/"app" do
      refute_match "typecheck/skipped", shell_output("#{bin}/arbor build --json")
      (testpath/"app/app.ts").append_lines 'const x: number = "no";'
      assert_match "TS2322", shell_output("#{bin}/arbor build --json 2>&1", 2)
    end
  end
end
