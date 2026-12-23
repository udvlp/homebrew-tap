cask "umlcraft" do
  version "0.31.0"
  sha256 "d64863aba1dffc019a293af86f952d8799b703f7a151a0a9a84399be892fe7c7"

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
