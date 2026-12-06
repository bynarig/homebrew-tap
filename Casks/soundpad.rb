cask "soundpad" do
  version "0.4.3"
  sha256 "5d4621315887a715f4165582a060c5f287e2233d53a12df5cb415079082ec6c0"

  url "https://github.com/bynarig/soundpad/releases/download/v#{version}/Soundpad-#{version}.zip",
      verified: "github.com/bynarig/soundpad/"
  name "Soundpad"
  desc "Free, open-source soundboard for Mac with a built-in virtual microphone"
  homepage "https://soundpad.bynarig.stream/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "Soundpad.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/Soundpad.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Soundpad",
    "~/Library/Caches/dev.soundpad.mac",
    "~/Library/Preferences/dev.soundpad.mac.plist",
  ]
end
