# Written by loaapp/arbor's release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Arbor < Formula
  desc "Durable, event-sourced runtime for trees of actors"
  homepage "https://github.com/loaapp/arbor"
  version "0.2.6"
  license :cannot_represent

  # the node type-checks an app with tsc, which it looks for on PATH and in
  # Homebrew's bin; without it every build skips the check (typecheck/skipped)
  depends_on "typescript"

  on_macos do
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.6/arbor-v0.2.6-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "e6206f7a217a3b8b575411a89a1d654c3da42f82411c0e80da67c55132338815"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.6/arbor-v0.2.6-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "9f2fab9f31ca1800328890943f360ddb150067a2ad90624d2395e0f8581b771a"
    end
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.6/arbor-v0.2.6-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "c2aadcf21753149115936f3e52057cec27f88322be07d0fd8f8d11ed1ce65ebc"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "v0.2.6", shell_output("#{bin}/arbor --version")
    # a new app builds with the type check made, and a type error fails it
    system bin/"arbor", "init", "--name", "tapcheck", "--dir", testpath/"app"
    cd testpath/"app" do
      refute_match "typecheck/skipped", shell_output("#{bin}/arbor build --json")
      (testpath/"app/app.ts").append_lines 'const x: number = "no";'
      assert_match "TS2322", shell_output("#{bin}/arbor build --json 2>&1", 2)
    end
  end
end
