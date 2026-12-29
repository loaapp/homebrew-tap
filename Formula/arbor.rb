# Written by loaapp/arbor's release (scripts/tap-formula.sh): not edited by hand.
class Arbor < Formula
  desc "Durable, event-sourced runtime for trees of actors"
  homepage "https://github.com/loaapp/arbor"
  version "0.4.0"
  license "MIT"

  # the node type-checks an app with tsc, which it looks for on PATH and in
  # Homebrew's bin; without it every build skips the check (typecheck/skipped)
  depends_on "typescript"

  on_macos do
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.4.0/arbor-v0.4.0-darwin-arm64.tar.gz"
      sha256 "b7d9f75f41dd71cefda0af02f457a22342e238e08ddb0e1e9925a1705b5f48dd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/arbor/releases/download/v0.4.0/arbor-v0.4.0-linux-amd64.tar.gz"
      sha256 "f7d8eb907e7d59ad64e232e6737e76de1aaa7abf7338c440d79700eea064e607"
    end
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.4.0/arbor-v0.4.0-linux-arm64.tar.gz"
      sha256 "6ac5f2807487839b37fb473481042a9a2ab26df9d491bdd9cbf4ba446e646d02"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "v0.4.0", shell_output("#{bin}/arbor --version")
    # a new app builds with the type check made, and a type error fails it
    system bin/"arbor", "init", "--name", "tapcheck", "--dir", testpath/"app"
    cd testpath/"app" do
      refute_match "typecheck/skipped", shell_output("#{bin}/arbor build --json")
      (testpath/"app/app.ts").append_lines 'const x: number = "no";'
      assert_match "TS2322", shell_output("#{bin}/arbor build --json 2>&1", 2)
    end
  end
end
