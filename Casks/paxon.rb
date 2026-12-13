cask "paxon" do
  version "4.0.4016"
  sha256 "ac34d8dd007b7ffeb10e623342dcb42a1dfd40b29454fb9d390c948ec805c534"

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
