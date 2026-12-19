class Batterybar < Formula
  desc "Native macOS menu bar battery monitor"
  homepage "https://github.com/luckyshot/batterybar"
  url "https://github.com/luckyshot/batterybar/archive/refs/tags/v0.2.2.tar.gz"
  sha256 "ac7581f5720404b1b423a17114ef91b774aff1c11dffa6849069c033d4574fec"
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
    EOS
  end

  test do
    assert_path_exists prefix/"BatteryBar.app/Contents/MacOS/BatteryBar"
    system "codesign", "--verify", "--strict", prefix/"BatteryBar.app"
  end
end
