cask "paxon" do
  version "4.0.4064"
  sha256 "f533f0758de0c3917c7573cc971ac576642fba46dc1d30b0ab71ff775b2cb3b7"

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
