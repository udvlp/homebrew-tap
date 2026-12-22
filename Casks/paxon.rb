cask "paxon" do
  version "4.0.4045"
  sha256 "804c7701833d3a6b7bd016cc6c34fe75d79a817fac17e174e8d32063f8b4ad3e"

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
