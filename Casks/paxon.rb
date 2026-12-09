cask "paxon" do
  version "4.0.4002"
  sha256 "d348b9a0c2671b309d5d5ec4e805c45634f82db3253d6a039cebfbd3e2fe2b4b"

  url "https://github.com/udvlp/Paxon-NT/releases/download/v#{version}/Paxon-#{version.major_minor}.0.#{version.patch}-macos-universal.dmg"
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
