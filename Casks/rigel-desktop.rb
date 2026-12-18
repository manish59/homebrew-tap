cask "rigel-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.9.0-beta.5"
  sha256 arm:   "d8fabff7c60940ac709180a6d5e6b300933c97c05eddf0f3f6120dc7e1b92ba5",
         intel: "d4f87cd93e0b3daa0bb55ebfeea4b0a0a39e5c38930e182fcb310184d1274614"

  url "https://github.com/manish59/rigel/releases/download/v#{version}/rigel-desktop-#{version}-#{arch}-apple-darwin.dmg"
  name "Rigel"
  desc "Fast, native, open-source API client"
  homepage "https://github.com/manish59/rigel"

  depends_on macos: ">= :big_sur"

  app "Rigel.app"

  zap trash: [
    "~/Library/Application Support/dev.rigel.Rigel",
    "~/Library/Caches/dev.rigel.Rigel",
  ]
end
