# Written by loaapp/arbor's release (scripts/tap-formula.sh): not edited by hand.
class Arbor < Formula
  desc "Durable, event-sourced runtime for trees of actors"
  homepage "https://github.com/loaapp/arbor"
  version "0.5.0"
  license "MIT"

  # the node type-checks an app with tsc, which it looks for on PATH and in
  # Homebrew's bin; without it every build skips the check (typecheck/skipped)
  depends_on "typescript"

  on_macos do
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.5.0/arbor-v0.5.0-darwin-arm64.tar.gz"
      sha256 "a6655dbd7f98373edd9583018f430ecbb72578eb67da3044de43285913857dc9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/arbor/releases/download/v0.5.0/arbor-v0.5.0-linux-amd64.tar.gz"
      sha256 "cc8169ef47e7c15befabb494d0acf27cd9ae9032d213410fdcf3b4510f07e1d3"
    end
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.5.0/arbor-v0.5.0-linux-arm64.tar.gz"
      sha256 "dbb7d28128d3881c63ff5ac9f799bd421988741ad2ba4bb4b2e2fe1f81652099"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "v0.5.0", shell_output("#{bin}/arbor --version")
    # a new app builds with the type check made, and a type error fails it
    system bin/"arbor", "init", "--name", "tapcheck", "--dir", testpath/"app"
    cd testpath/"app" do
      refute_match "typecheck/skipped", shell_output("#{bin}/arbor build --json")
      (testpath/"app/app.ts").append_lines 'const x: number = "no";'
      assert_match "TS2322", shell_output("#{bin}/arbor build --json 2>&1", 2)
    end
  end
end
