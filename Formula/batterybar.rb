class Batterybar < Formula
  desc "Native macOS menu bar battery monitor"
  homepage "https://github.com/luckyshot/batterybar"
  url "https://github.com/luckyshot/batterybar/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "4cbe8dab670d99e30cde09a32b49f9f43ea4a115b8af2fd03afbd5e8876c0480"
  license "GPL-3.0-only"

  depends_on :macos

  def install
    system "/bin/zsh", "build.sh"
    prefix.install "build/BatteryBar.app"
  end

  def caveats
    <<~EOS
      Launch BatteryBar with
        open "#{opt_prefix}/BatteryBar.app"

      To show it in Applications, add a link (needed only once):
        ln -s "#{opt_prefix}/BatteryBar.app" /Applications/
    EOS
  end

  test do
    assert_path_exists prefix/"BatteryBar.app/Contents/MacOS/BatteryBar"
    system "codesign", "--verify", "--strict", prefix/"BatteryBar.app"
  end
end
