cask "umlcraft" do
  version "0.26.1"
  sha256 "0cb5e92884c0ff5ff487b25c091cd47318649a3f3647523fa51882dad8fcebe4"

  url "https://github.com/udvlp/UmlCraft/releases/download/v#{version}/UmlCraft-#{version}-macos-universal.dmg",
      verified: "github.com/udvlp/UmlCraft/"
  name "UmlCraft"
  desc "UML modeling tool"
  homepage "https://umlcraft.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "UmlCraft.app"
  binary "#{appdir}/UmlCraft.app/Contents/MacOS/umlcraft-cli"

  zap trash: [
    "~/Library/Application Support/UmlCraft",
    "~/Library/Saved Application State/com.umlcraft.app.savedState",
  ]
end
