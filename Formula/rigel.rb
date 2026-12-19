class Rigel < Formula
  desc "Fast, native, open-source API client (CLI runner)"
  homepage "https://github.com/manish59/rigel"
  version "1.0.0-rc.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/manish59/rigel/releases/download/v1.0.0-rc.1/rigel-1.0.0-rc.1-aarch64-apple-darwin.tar.gz"
      sha256 "940b35bd45964febf75a6c3ea4b87d8488c9cfd3785c5e26351614114a768daf"
    end
    on_intel do
      url "https://github.com/manish59/rigel/releases/download/v1.0.0-rc.1/rigel-1.0.0-rc.1-x86_64-apple-darwin.tar.gz"
      sha256 "ad9095c00eeafdc68037911b7c729757027b20fc4fe9759052695517c5a8e9a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/manish59/rigel/releases/download/v1.0.0-rc.1/rigel-1.0.0-rc.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "da3437f03c62202fcf02e5361eb80d90d5e9d0976f6901c195f4b1ba194bb276"
    end
    on_intel do
      url "https://github.com/manish59/rigel/releases/download/v1.0.0-rc.1/rigel-1.0.0-rc.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2c4acaf1735f8cbfcf2b839560747fde63c2d1df624078777bc6ae66a1629f0"
    end
  end

  def install
    bin.install "rigel"
  end

  def caveats
    <<~EOS
      To connect Rigel to your AI assistants (Claude Code, Codex, Cursor, ...), run:
        rigel mcp status
        rigel mcp install --client all --scope user --write --profile all
      Homebrew never edits those configs. Remove the entries before uninstalling with:
        rigel mcp uninstall --client all --scope user --write
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rigel --version")
  end
end
