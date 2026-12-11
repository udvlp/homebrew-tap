cask "paxon" do
  version "4.0.4009"
  sha256 "48e465e2624e832ce30f303c23ce53aca343696f971fd9d8247610e2593be24c"

  url "https://github.com/udvlp/Paxon-NT/releases/download/v#{version}/Paxon-#{version}-macos-universal.dmg"
  name "Paxon NT"
  desc "Packet-radio terminal"
  homepage "https://www.paxon.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Paxon.app"

  zap trash: [
    "~/Library/Application Support/Paxon",
    "~/Library/Application Support/Ulf Haueisen/Paxon",
    "~/Library/Saved Application State/app.paxon.Paxon.savedState",
  ]
end
