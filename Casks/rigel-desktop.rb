cask "rigel-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.9.0-beta.4"
  sha256 arm:   "3125bd74327bc9f276efbf21af4557c94a05c8d34ad2f52d9fef385f2784f402",
         intel: "98e1b55a90acf27185795938572cd82b76a001a579deae0ba745ac331aefa6ff"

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
