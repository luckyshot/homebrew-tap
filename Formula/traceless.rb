class Traceless < Formula
  desc "See and remove hidden metadata from photos, music, videos and PDFs"
  homepage "https://github.com/luckyshot/traceless"
  url "https://github.com/luckyshot/traceless/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "222750efc8919875a402fca2b50531072edad3834ce8525e5dacfa5412eb8f8f"
  license "MIT"

  depends_on macos: :sonoma

  def install
    system "/bin/zsh", "build.sh"
    prefix.install "build/Traceless.app"
  end

  def caveats
    <<~EOS
      Launch Traceless with
        open "#{opt_prefix}/Traceless.app"

      To show it in Applications, add a link (needed only once):
        ln -s "#{opt_prefix}/Traceless.app" /Applications/
    EOS
  end

  test do
    assert_path_exists prefix/"Traceless.app/Contents/MacOS/Traceless"
    system "codesign", "--verify", "--strict", prefix/"Traceless.app"
  end
end
