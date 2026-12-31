class Teext < Formula
  desc "Native menu bar text utility"
  homepage "https://github.com/luckyshot/teext"
  url "https://github.com/luckyshot/teext/archive/refs/tags/v0.1.5.tar.gz"
  sha256 "7073aa96f08a3bdd07f8741d18c1d85e949c966a314b7281a9a2f6bbc08b4fbc"
  license "MIT"

  depends_on :macos

  def install
    system "make"
    prefix.install "build/Teext.app"
  end

  def caveats
    <<~EOS
      Launch Teext with
        open "#{opt_prefix}/Teext.app"

      To show it in Applications, add a link (needed only once):
        ln -s "#{opt_prefix}/Teext.app" /Applications/
    EOS
  end

  test do
    assert_predicate prefix/"Teext.app/Contents/MacOS/teext", :executable?
    system "codesign", "--verify", "--strict", prefix/"Teext.app"
  end
end
