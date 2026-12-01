cask "umlcraft" do
  version "@VERSION@"
  sha256 "@SHA256@"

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
