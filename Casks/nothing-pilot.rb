cask "nothing-pilot" do
  version "0.2.2"
  sha256 "e6fe4d6cbca5dbafb56516a1240cc8ae4980bb23b303a8af9b61241ca82da5c5"

  url "https://github.com/shivambhotika/nothing-pilot/releases/download/v#{version}/NothingPilot-#{version}-macos.zip"
  name "Nothing Pilot"
  desc "macOS notch cockpit for Nothing & CMF buds and AI coding agents"
  homepage "https://nothing-pilot.vercel.app"

  depends_on macos: ">= :sonoma"

  app "Nothing Pilot.app"
  binary "#{appdir}/Nothing Pilot.app/Contents/Resources/bin/pilot"

  zap trash: [
    "~/Library/Application Support/NothingPilot",
    "~/Library/Preferences/com.nothingpilot.app.plist",
  ]
end
