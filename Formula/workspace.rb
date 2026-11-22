# Written by loaapp/workspace's release (scripts/tap-formula.sh): not edited by hand.
require_relative "../lib/private_release"

class Workspace < Formula
  desc "Place for an agent to work on code without living there"
  homepage "https://github.com/loaapp/workspace"
  version "0.11.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/loaapp/workspace/releases/download/v0.11.2/workspace_v0.11.2_darwin_arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "ad1b910877ffd79351301032f317495c4374d6374e4cf158e3b17ad212a41fe0"
    end
    on_intel do
      url "https://github.com/loaapp/workspace/releases/download/v0.11.2/workspace_v0.11.2_darwin_amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "885c219740b73f622d4d577edd82b67e3436ce1dc2d6f144a1228ccb6a140c7a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loaapp/workspace/releases/download/v0.11.2/workspace_v0.11.2_linux_amd64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "e2ef27feffea04b39962753bca40047b81cefb994e116cf3f9033a6b6c96687c"
    end
    on_arm do
      url "https://github.com/loaapp/workspace/releases/download/v0.11.2/workspace_v0.11.2_linux_arm64.tar.gz", using: GitHubPrivateReleaseDownloadStrategy
      sha256 "26002344e01cd0b712ecf7f13f53da60232b85919e9c3238a40cd06e58d66b8f"
    end
  end

  def install
    bin.install "workspace"
    # the example configurations, for the caveats' first step
    pkgshare.install Dir["*.yaml"]
  end

  def support
    "#{Dir.home}/Library/Application Support/run.loa.workspace"
  end

  def caveats
    return unless OS.mac?

    <<~TEXT
      The daemon serves one workspace, named by its configuration, which you write once:

        mkdir -p "#{support}/config" "#{support}/data" ~/Library/Logs/Workspace
        chmod 0700 "#{support}" "#{support}/config" "#{support}/data"
        sed "s|__HOME__|$HOME|g" #{opt_pkgshare}/workspace.macos.yaml > "#{support}/config/workspace.yaml"

      Set root in it to your repository's directory (and listen, if 127.0.0.1:7443 is taken).
      A token for the sessions that call it (printed once):

        workspace token new --config "#{support}/config/workspace.yaml"

      Then:  brew services start workspace
      Logs:  ~/Library/Logs/Workspace/
    TEXT
  end

  service do
    name macos: "run.loa.workspace"
    run macos: [opt_bin/"workspace", "serve", "--config",
                "#{Dir.home}/Library/Application Support/run.loa.workspace/config/workspace.yaml"]
    working_dir "#{Dir.home}/Library/Application Support/run.loa.workspace"
    log_path "#{Dir.home}/Library/Logs/Workspace/workspace.log"
    error_log_path "#{Dir.home}/Library/Logs/Workspace/workspace.err.log"
    keep_alive true
    # a daemon that cannot start (a configuration fault) is tried again every ten seconds
    throttle_interval 10
    environment_variables PATH: std_service_path_env
  end

  test do
    assert_match "v0.11.2", shell_output("#{bin}/workspace --version")
  end
end
