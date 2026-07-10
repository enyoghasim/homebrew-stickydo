cask "stickydo" do
  version "1.0.0"
  sha256 "a9811834a1ca292e72eff4fa8e614895b2cc78b1bbee0cdb4ad0fa437daabe3b"

  url "https://github.com/enyoghasim/homebrew-stickydo/releases/download/v#{version}/StickyDo-v#{version}.zip"
  name "StickyDo"
  desc "Always-visible floating todo list for the menu bar, with due-date reminders"
  homepage "https://github.com/enyoghasim/sticky-do"

  app "StickyDo.app"

  postflight do
    # StickyDo isn't notarized yet (no paid Apple Developer account) - strip
    # the quarantine flag Homebrew itself applies on download so Gatekeeper
    # doesn't block first launch. Same interim pattern as
    # github.com/Pariola-droid/homebrew-zeity; revisit once StickyDo ships
    # with a Developer ID + notarization.
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/StickyDo.app"]
  end

  zap trash: [
    "~/Library/Containers/com.stickydo",
  ]
end
