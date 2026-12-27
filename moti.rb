class Moti < Formula
  desc "Motivational quotes menu bar app for macOS"
  homepage "https://trymoti.app"

  url "https://www.trymoti.app/Moti.dmg"
  sha256 "2b3251eef61555e11ece93755a969597061b8c7a5c540ebdeb21e063c65a5ef4"
  version "0.2.0"
  license "MIT"

  depends_on :macos => :sonoma

  def install
    system "curl", "-L", "-o", "Moti.dmg", "https://www.trymoti.app/download?v=0.2.0&from=brew"
    system "hdiutil", "attach", "Moti.dmg", "-nobrowse", "-mountpoint", "/Volumes/Moti"
    cp_r "/Volumes/Moti/Moti.app", "#{prefix}/"
    system "hdiutil", "detach", "/Volumes/Moti"
  end
end
