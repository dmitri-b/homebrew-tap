cask "lightpaper" do
  version "0.1.22"
  sha256 "0b8280b0cf30dcc6a7f2d03f2a10dcef78b70119821fbe31352b2f1df7a9b2b8"

  url "https://github.com/dmitri-b/lightpaper/releases/download/v#{version}/Lightpaper.saver.zip"
  name "Lightpaper"
  desc "Lightroom cache mosaic screen saver"
  homepage "https://github.com/dmitri-b/lightpaper"

  depends_on macos: :sonoma

  screen_saver "Lightpaper.saver"

  # macOS caches the loaded screen saver bundle, so after an in-place upgrade
  # the old version keeps activating on idle until these agents are bounced.
  # Both relaunch on demand, so killing them is harmless. Either may not be
  # running (legacyScreenSaver only is while the saver or its wallpaper is up),
  # and a missing process mustn't fail the install.
  postflight_steps do
    terminate_process "legacyScreenSaver", must_succeed: false
    terminate_process "WallpaperAgent",    must_succeed: false
  end

  caveats <<~EOS
    Lightpaper is not notarized. If macOS blocks it, clear the quarantine flag:
      xattr -dr com.apple.quarantine ~/"Library/Screen Savers/Lightpaper.saver"

    Then choose Lightpaper in System Settings > Screen Saver.

    If a previously-running version still appears on idle after upgrading,
    log out and back in (or reboot) to force macOS to reload the bundle.
  EOS
end
