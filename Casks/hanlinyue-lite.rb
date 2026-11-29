cask "hanlinyue-lite" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.0"
  sha256 arm:   "a9a8990fd0fac187ff6026d218316781db7d2d2aded80073cecb75c61eef9f06",
         intel: "3a1c9af934e8d2f1d58136f6aa9e9027e18d34f6dac03b4644a364470f87ad65"

  url "https://github.com/Xm798/hanlinyue-lite/releases/download/v#{version}/Hanlinyue-Lite-#{version}-#{arch}.zip"
  name "Hanlinyue Lite"
  desc "Native configuration tool for the Hanlinyue Free 3 page turner"
  homepage "https://github.com/Xm798/hanlinyue-lite"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Hanlinyue Lite.app"

  uninstall launchctl: [
              "io.github.xm798.hanlinyue-lite.apply",
              "io.github.xm798.hanlinyue-lite.hidutil",
            ],
            delete:    [
              "/Library/Application Support/HanlinyueLite",
              "/Library/LaunchDaemons/io.github.xm798.hanlinyue-lite.apply.plist",
              "/Library/LaunchDaemons/io.github.xm798.hanlinyue-lite.hidutil.plist",
            ]

  zap trash: [
    "~/Library/Application Support/HanlinyueLite",
    "~/Library/LaunchAgents/io.github.xm798.hanlinyue-lite.hidutil.plist",
    "~/Library/Preferences/io.github.xm798.hanlinyue-lite.plist",
  ]

  caveats <<~EOS
    #{token} is ad-hoc signed and not notarized. If macOS refuses to open it, run:
      xattr -dr com.apple.quarantine "#{appdir}/Hanlinyue Lite.app"
  EOS
end
