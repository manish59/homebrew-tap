class Rigel < Formula
  desc "Fast, native, open-source API client (CLI runner)"
  homepage "https://github.com/manish59/rigel"
  version "0.9.0-beta.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/manish59/rigel/releases/download/v0.9.0-beta.5/rigel-0.9.0-beta.5-aarch64-apple-darwin.tar.gz"
      sha256 "a942d88dd4a27018b2cbbb358116d0763c175b503ea424dd40cb5a4ffdb8cd3c"
    end
    on_intel do
      url "https://github.com/manish59/rigel/releases/download/v0.9.0-beta.5/rigel-0.9.0-beta.5-x86_64-apple-darwin.tar.gz"
      sha256 "21cad84a34715a59ed0f9905099f7b64553effe20b82ffa77971bcc88e83a7f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/manish59/rigel/releases/download/v0.9.0-beta.5/rigel-0.9.0-beta.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99504754a034b21fef51978913b3e412f63f2c334c7d9f9cdecc19a2a048c142"
    end
    on_intel do
      url "https://github.com/manish59/rigel/releases/download/v0.9.0-beta.5/rigel-0.9.0-beta.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec60ea3d39dc84190dd13dc81f0886b8d734e29a2fb394e39f8be90954cae7d5"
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
