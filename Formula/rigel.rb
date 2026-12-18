class Rigel < Formula
  desc "Fast, native, open-source API client (CLI runner)"
  homepage "https://github.com/manish59/rigel"
  version "0.9.0-beta.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/manish59/rigel/releases/download/v0.9.0-beta.4/rigel-0.9.0-beta.4-aarch64-apple-darwin.tar.gz"
      sha256 "579df715d29640be799ef6200fcecf4ba6e31ba830c18fb8ac5377da15215f05"
    end
    on_intel do
      url "https://github.com/manish59/rigel/releases/download/v0.9.0-beta.4/rigel-0.9.0-beta.4-x86_64-apple-darwin.tar.gz"
      sha256 "52171ca7e726d6b94477f362534e9d4e66ccdd54388536f66c53e62bc50bb888"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/manish59/rigel/releases/download/v0.9.0-beta.4/rigel-0.9.0-beta.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "97153818f026a798ea4e1380b97208160652f2f25617132c2dfd16803b6bef08"
    end
    on_intel do
      url "https://github.com/manish59/rigel/releases/download/v0.9.0-beta.4/rigel-0.9.0-beta.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03c416e83bd31035dc8dd33eee792b73f674c3424587c4bbcc0e2e2ad56c57bc"
    end
  end

  def install
    bin.install "rigel"
  end

  def caveats
    <<~EOS
      To connect Rigel to your AI assistants (Claude Code, Codex, Cursor, ...), run:
        rigel mcp status
        rigel mcp install --client all --scope user --write
      Homebrew never edits those configs. Remove the entries before uninstalling with:
        rigel mcp uninstall --client all --scope user --write
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rigel --version")
  end
end
