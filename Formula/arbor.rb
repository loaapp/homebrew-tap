# Written by loaapp/arbor's release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Arbor < Formula
  desc "Durable, event-sourced runtime for trees of actors"
  homepage "https://github.com/loaapp/arbor"
  version "0.2.1"
  license :cannot_represent

  # the node type-checks an app with tsc, which it looks for on PATH and in
  # Homebrew's bin; without it every build skips the check (typecheck/skipped)
  depends_on "typescript"

  on_macos do
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.1/arbor-v0.2.1-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "80b7cf742af9a68eb86d6161a740695ba11ca245a84047dea01ca4753e3f7b29"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.1/arbor-v0.2.1-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "db463a96c18e5bfdb359e1b7cb9cb12a634162efd4bd76ab2a57eb0399e921fa"
    end
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.1/arbor-v0.2.1-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "5a216135b0742a5d9b482e44372d3b084100f61e0da3ec30e5b8ad8988fb74bd"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "v0.2.1", shell_output("#{bin}/arbor --version")
    # a new app builds with the type check made, and a type error fails it
    system bin/"arbor", "init", "--name", "tapcheck", "--dir", testpath/"app"
    cd testpath/"app" do
      refute_match "typecheck/skipped", shell_output("#{bin}/arbor build --json")
      (testpath/"app/app.ts").append_lines 'const x: number = "no";'
      assert_match "TS2322", shell_output("#{bin}/arbor build --json 2>&1", 2)
    end
  end
end
