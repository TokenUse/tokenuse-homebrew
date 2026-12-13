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
      url "https://github.com/tokenuse/tokenuse/releases/download/v0.4.10/tokenuse_0.4.10_darwin_amd64.tar.gz"
      sha256 "5575144a96599697c8ced366d6bc72d79bfe52b5f5d52b731cb681f08d5907ed"
    end

    on_arm do
      url "https://github.com/tokenuse/tokenuse/releases/download/v0.4.10/tokenuse_0.4.10_darwin_arm64.tar.gz"
      sha256 "64214d8e1d725f5d161e0dc885f07853deb88f5b42e57993a03893afdfdd0056"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tokenuse/tokenuse/releases/download/v0.4.10/tokenuse_0.4.10_linux_amd64.tar.gz"
      sha256 "986034fe6cbdf8460dd116d4ef5b84a6e70856c16aa7c9a026686941490c5f2f"
    end

    on_arm do
      url "https://github.com/tokenuse/tokenuse/releases/download/v0.4.10/tokenuse_0.4.10_linux_arm64.tar.gz"
      sha256 "9994f017b9555e257c5121b1bdada6bf583868302a634ee73878ee60a4fb433f"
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
