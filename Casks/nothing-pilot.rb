cask "nothing-pilot" do
  version "0.2.1"
  sha256 "553d3c1c0ba576ac414bc99d3b77f84aa1da5a8dc7d77a88a943b780d060a4b1"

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
