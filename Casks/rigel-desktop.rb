cask "rigel-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.0.0-rc.1"
  sha256 arm:   "d18885cc25a31a93031946e7fabca9cb8a2752e2c2c4870182f029267c476269",
         intel: "521b66654178b27af198807653038f8757531cf5231607e776e421ae7e369c2f"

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
