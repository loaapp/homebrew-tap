# Written by loaapp/arbor's release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Arbor < Formula
  desc "Durable, event-sourced runtime for trees of actors"
  homepage "https://github.com/loaapp/arbor"
  version "0.2.4"
  license :cannot_represent

  # the node type-checks an app with tsc, which it looks for on PATH and in
  # Homebrew's bin; without it every build skips the check (typecheck/skipped)
  depends_on "typescript"

  on_macos do
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.4/arbor-v0.2.4-darwin-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "5ec78e223258828e39e588b9a9f17f85e664ffbee02444b062c81096c1e859a4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.4/arbor-v0.2.4-linux-amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "cc9e96934cf0ae3accedf7984076965e7e46e9e1ee48b69d99857c45fae8b6fe"
    end
    on_arm do
      url "https://github.com/loaapp/arbor/releases/download/v0.2.4/arbor-v0.2.4-linux-arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "dbee4a156f2e84185266a9eb11b253655ab6e4821b0079f12cd64a0d2ace5049"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "v0.2.4", shell_output("#{bin}/arbor --version")
    # a new app builds with the type check made, and a type error fails it
    system bin/"arbor", "init", "--name", "tapcheck", "--dir", testpath/"app"
    cd testpath/"app" do
      refute_match "typecheck/skipped", shell_output("#{bin}/arbor build --json")
      (testpath/"app/app.ts").append_lines 'const x: number = "no";'
      assert_match "TS2322", shell_output("#{bin}/arbor build --json 2>&1", 2)
    end
  end
end
