class Youget < Formula
  desc "Desktop app for downloading video and audio with yt-dlp"
  homepage "https://github.com/luckyshot/youget"
  url "https://github.com/luckyshot/youget/releases/download/v0.2.0/YouGet_0.2.0_universal.dmg", using: :nounzip
  sha256 "8f61111914dfd516126dcf8f56af480414ec8fd9f8de93fa9bd30b5807574ab5"
  license "MIT"

  depends_on "sevenzip" => :build
  depends_on :macos

  def install
    # Homebrew's sandbox can't mount disk images, so extract the app instead.
    system "7zz", "x", "-snld", Dir["*.dmg"].first, "-oimage"
    prefix.install buildpath.glob("image/**/YouGet.app").first
  end

  def caveats
    <<~EOS
      Launch YouGet with
        open "#{opt_prefix}/YouGet.app"

      To show it in Applications, add a link (needed only once):
        ln -s "#{opt_prefix}/YouGet.app" /Applications/
    EOS
  end

  test do
    assert_predicate prefix/"YouGet.app/Contents/MacOS/youget", :executable?
    system "codesign", "--verify", "--strict", prefix/"YouGet.app"
  end
end
