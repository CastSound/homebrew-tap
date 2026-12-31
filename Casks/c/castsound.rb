# typed: strict
# frozen_string_literal: true

cask "castsound" do
  version "1.0.44"
  sha256 "24ff267f83649b9526e180df4e713d54a5bc29a4a7740acbc394996331a6da0d"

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

  # Homebrew also runs uninstall actions on upgrades and reinstalls.
  uninstall_postflight_steps do
    remove "Library/Application Support/com.devculi.castsound/.managed_by_homebrew", base: :home
  end

  zap script: {
    executable: "#{appdir}/CastSound.app/Contents/MacOS/castsound-uninstall",
    args:       ["-y"],
  }

  zap trash: [
    "~/Library/Application Support/CastSound",
    "~/Library/Application Support/com.devculi.castsound",
    "~/Library/Caches/com.devculi.castsound",
    "~/Library/Preferences/com.devculi.castsound.plist",
  ]

  caveats <<~EOS
    A normal uninstall keeps the system audio drivers and USB helper.
    To remove them and your CastSound settings, use
      brew uninstall --cask --zap castsound/tap/castsound
  EOS
end
