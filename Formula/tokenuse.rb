class Tokenuse < Formula
  desc "Track Claude Code and OpenAI Codex usage and costs"
  homepage "https://tokenuse.ai"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_intel do
      url "https://github.com/tokenuse/tokenuse/releases/download/v0.4.9/tokenuse_0.4.9_darwin_amd64.tar.gz"
      sha256 "fd8204f8b1201ea8730112fd71ca6fbc34fcfbc06b6ce355ffbc943abed6adcb"
    end

    on_arm do
      url "https://github.com/tokenuse/tokenuse/releases/download/v0.4.9/tokenuse_0.4.9_darwin_arm64.tar.gz"
      sha256 "698dd072443bd3bc4711fc2b284ba52272d7bc22a5cf50cec23ccf104e1a5615"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tokenuse/tokenuse/releases/download/v0.4.9/tokenuse_0.4.9_linux_amd64.tar.gz"
      sha256 "60e9324b43970e05b7c67ad76e9fdf1b7cf03837e87f1c8a9056f494635fa0fa"
    end

    on_arm do
      url "https://github.com/tokenuse/tokenuse/releases/download/v0.4.9/tokenuse_0.4.9_linux_arm64.tar.gz"
      sha256 "33c66d615e58d1ab29a909644e26a13d08f0cfcfa37fa0c35f1603ce40fca496"
    end
  end

  def install
    bin.install "tokenuse"
    pkgshare.install "LICENSE" if File.exist?("LICENSE")
    pkgshare.install "THIRD-PARTY-NOTICES.txt" if File.exist?("THIRD-PARTY-NOTICES.txt")
  end

  def caveats
    <<~EOS
      Run `tokenuse` to sign in and start the per-user background tracker.

      Before uninstalling the package, run:
        tokenuse uninstall

      That stops and removes the tracker service, removes the managed daemon
      binary, and offers to delete local TokenUse data. If the tokenuse command
      does not have the uninstall command yet, run `tokenuse logout` first and
      type `delete` when prompted. If the tokenuse command is already gone,
      remove these paths manually:
        macOS:  ~/Library/LaunchAgents/ai.tokenuse.tracker.plist
        Linux:  ~/.config/systemd/user/tokenuse-tracker.service
        binary: ~/.local/share/tokenuse/bin/tokenuse
        data:   ~/.config/tokenuse ~/.local/share/tokenuse ~/.cache/tokenuse
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokenuse version")
  end
end
