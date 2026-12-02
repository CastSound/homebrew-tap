# typed: strict
# frozen_string_literal: true

cask "castsound" do
  version "1.0.39"
  sha256 "36a625f3017ab7f5e8f5f2a3afb2b3cf474f7d1185841aa0863565e4cfc8bcb0"

  url "https://github.com/CastSound/CastSound-Desktop/releases/download/v#{version}/CastSound-#{version}-macos-universal.dmg"
  name "CastSound"
  desc "Turn your smartphone into complete PC peripherals with ultra-low latency"
  homepage "https://castsound.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "CastSound.app"

  postflight_steps do
    mkdir_p "Library/Application Support/com.devculi.castsound", base: :home
    touch "Library/Application Support/com.devculi.castsound/.managed_by_homebrew", base: :home
  end

  uninstall script: {
    executable:   "#{appdir}/CastSound.app/Contents/MacOS/castsound-uninstall",
    args:         ["-y"],
    sudo:         true,
    must_succeed: false,
  }
  uninstall delete: [
    "#{appdir}/CastSound.app",
  ]

  zap trash: [
    "~/Library/Application Support/CastSound",
    "~/Library/Application Support/com.devculi.castsound",
    "~/Library/Caches/com.devculi.castsound",
    "~/Library/Preferences/com.devculi.castsound.plist",
  ]
end
