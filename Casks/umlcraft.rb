cask "umlcraft" do
  version "0.28.1"
  sha256 "09d9e215dee6ec296c31067bb38eed3dc0c4269814e324d0971eeaf9d7829eb2"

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
