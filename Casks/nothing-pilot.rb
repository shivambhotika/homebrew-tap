cask "nothing-pilot" do
  version "0.2.0"
  sha256 "bcb577d6d9101d10b22fe253bc48a306adfdbcb599b16b9147ee15acf4fa24c4"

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
