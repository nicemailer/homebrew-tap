cask "nicemailer" do
  # One disk image per architecture: `arch` picks the file name suffix and
  # `sha256` the checksum matching the Mac Homebrew runs on.
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.4.2"
  sha256 arm:   "301b1a16b56d7ec396e2747ee15ad347de6581aaf282cedf0a62871a70f48896",
         intel: "cdc828eb3ff2f516c203ccf6d7cc56f646e1331b091d9bbe511f84a68d2f714c"

  url "https://github.com/nicemailer/nicemailer/releases/download/v#{version}/NiceMailer-#{version}-#{arch}.dmg"
  name "NiceMailer"
  desc "Fast, calm, local-first email client for macOS"
  homepage "https://nicemailer.org"

  livecheck do
    url "https://github.com/nicemailer/nicemailer"
    strategy :github_latest
  end

  # Sparkle updates the app: `brew upgrade` leaves it alone by default.
  auto_updates true
  depends_on macos: :sonoma

  app "NiceMailer.app"

  # The CLI ships inside the app; link it into Homebrew's bin.
  binary "#{appdir}/NiceMailer.app/Contents/Helpers/nicemailer"

  uninstall launchctl: "eu.nicemailer.core",
            quit:      "eu.nicemailer.NiceMailer"

  zap trash: [
    "~/Library/Application Support/NiceMailer",
    "~/Library/Caches/eu.nicemailer.NiceMailer",
    "~/Library/HTTPStorages/eu.nicemailer.NiceMailer",
    "~/Library/LaunchAgents/eu.nicemailer.core.plist",
    "~/Library/Preferences/eu.nicemailer.NiceMailer.plist",
    "~/Library/Saved Application State/eu.nicemailer.NiceMailer.savedState",
    "~/Library/WebKit/eu.nicemailer.NiceMailer",
  ]

  caveats <<~EOS
    The `nicemailer` command-line client, shipped inside the app at
    NiceMailer.app/Contents/Helpers/nicemailer, is linked into #{HOMEBREW_PREFIX}/bin.
    The app updates itself (Sparkle); Homebrew only installs it.
  EOS
end
