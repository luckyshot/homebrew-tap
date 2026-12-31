class Batterybar < Formula
  desc "Native macOS menu bar battery monitor"
  homepage "https://github.com/luckyshot/batterybar"
  url "https://github.com/luckyshot/batterybar/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "a331a6357b06ecf6b9726fecb8da0f94c56a625b438049b572c47667237bef24"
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
