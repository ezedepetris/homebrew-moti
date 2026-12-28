class Moti < Formula
  desc "Motivational quotes menu bar app for macOS"
  homepage "https://trymoti.app"

  url "https://www.trymoti.app/Moti.dmg"
  sha256 "8bc9bc08104b9217848a62619dd51fd844b9b3b2edd43aa1234c3e0cd2e1e497"
  version "0.3.0"
  license "MIT"

  depends_on :macos => :sonoma

  def install
    system "curl", "-L", "-o", "Moti.dmg", "https://www.trymoti.app/download?v=0.3.0&from=brew"
    system "hdiutil", "attach", "Moti.dmg", "-nobrowse", "-mountpoint", "/Volumes/Moti"
    cp_r "/Volumes/Moti/Moti.app", "#{prefix}/"
    system "hdiutil", "detach", "/Volumes/Moti"
  end
end
