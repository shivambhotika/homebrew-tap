cask "nothing-pilot" do
  version "0.1.0"
  sha256 "95c209aca80a6bd39aaa6c86e7211cb5ae275139bbec5b23b0ac828c7c4ee151"

  url "https://github.com/shivambhotika/nothing-pilot/releases/download/v#{version}/NothingPilot-#{version}-macos.zip"
  name "Nothing Pilot"
  desc "macOS Notch cockpit, Nothing & CMF earbud controller, and local AI coding agent approval bridge"
  homepage "https://nothing-pilot.vercel.app/"

  depends_on macos: ">= :sonoma"

  app "Nothing Pilot.app"
  binary "#{appdir}/Nothing Pilot.app/Contents/Resources/bin/pilot"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Nothing Pilot.app"],
                   must_succeed: false
  end

  uninstall quit: "com.nothingpilot.app"

  zap trash: [
    "~/Library/Application Support/NothingPilot",
    "~/Library/Preferences/com.nothingpilot.app.plist",
  ]
end
