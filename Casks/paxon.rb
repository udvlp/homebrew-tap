cask "paxon" do
  version "4.0.4027"
  sha256 "c6b639596b861766052a047f1224c1509150a83c9e32534e2e7f4c95a44d02e1"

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
