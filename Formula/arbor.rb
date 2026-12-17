# Written by loaapp/arbor's release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Arbor < Formula
  desc "Durable, event-sourced runtime for trees of actors"
  homepage "https://github.com/loaapp/arbor"
  version "0.2.12"
  license :cannot_represent

  # the node type-checks an app with tsc, which it looks for on PATH and in
  # Homebrew's bin; without it every build skips the check (typecheck/skipped)
  depends_on "typescript"

  on_macos do
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.12/arbor-v0.2.12-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "16a45dcf0b528d05b47146dadb67559d3d32708a2c0e466d3ea8a32abca3cb01"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.12/arbor-v0.2.12-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "959f39cc156a48236f8a1e37078ffb1156b6535d3f50dc0df0c7fb57b12529dd"
    end
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.12/arbor-v0.2.12-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "a920f7b7e105f95f8377db8ab8bbfed0f14c3eb676047b8587f8e9194d57941d"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "v0.2.12", shell_output("#{bin}/arbor --version")
    # a new app builds with the type check made, and a type error fails it
    system bin/"arbor", "init", "--name", "tapcheck", "--dir", testpath/"app"
    cd testpath/"app" do
      refute_match "typecheck/skipped", shell_output("#{bin}/arbor build --json")
      (testpath/"app/app.ts").append_lines 'const x: number = "no";'
      assert_match "TS2322", shell_output("#{bin}/arbor build --json 2>&1", 2)
    end
  end
end
