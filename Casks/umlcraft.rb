cask "umlcraft" do
  version "0.27.1"
  sha256 "e802ea772441cb47628703b4d67e43d8ee06891814b3d20825f2eed447d46a29"

  url "https://github.com/udvlp/UmlCraft/releases/download/v#{version}/UmlCraft-#{version}-macos-universal.dmg"
  name "UmlCraft"
  desc "UML modeling tool"
  homepage "https://umlcraft.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "UmlCraft.app"
  binary "#{appdir}/UmlCraft.app/Contents/MacOS/umlcraft-cli"

  zap trash: [
    "~/Library/Application Support/UmlCraft",
    "~/Library/Saved Application State/com.umlcraft.app.savedState",
  ]
end
