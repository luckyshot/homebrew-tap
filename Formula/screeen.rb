class Screeen < Formula
  desc "Native macOS menu bar screen capture utility"
  homepage "https://github.com/luckyshot/screeen"
  url "https://github.com/luckyshot/screeen/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "185472a98f5f48d3b02bd5fce41268c435c96dcd475f3adabb3fd8d6217a0a96"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    system "make"
    prefix.install "build/Screeen.app"
  end

  def caveats
    <<~EOS
      Launch Screeen with
        open "#{opt_prefix}/Screeen.app"

      To show it in Applications, add a link (needed only once):
        ln -s "#{opt_prefix}/Screeen.app" /Applications/

      macOS may request Screen Recording permission on first use.
    EOS
  end

  test do
    assert_predicate prefix/"Screeen.app/Contents/MacOS/screeen", :executable?
    system "codesign", "--verify", "--strict", prefix/"Screeen.app"
  end
end
