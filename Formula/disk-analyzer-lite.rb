class DiskAnalyzerLite < Formula
  desc "Treemap disk usage analyzer"
  homepage "https://github.com/luckyshot/disk-analyzer-lite"
  url "https://github.com/luckyshot/disk-analyzer-lite/releases/download/v0.1.0/Disk.Analyzer.Lite_universal.app.tar.gz"
  sha256 "906022bc287facbb9dd2d54c2f67c0f37d5e2d8c408c840b560107559f3c5e26"
  license "MIT"

  depends_on :macos

  def install
    app = buildpath.glob("**/Disk Analyzer Lite.app").first || buildpath
    (prefix/"Disk Analyzer Lite.app").install app/"Contents"
    # The published bundle is only linker-signed, so sign it as a whole.
    system "codesign", "--force", "--sign", "-", prefix/"Disk Analyzer Lite.app"
  end

  def caveats
    <<~EOS
      Launch Disk Analyzer Lite with
        open "#{opt_prefix}/Disk Analyzer Lite.app"

      To show it in Applications, add a link (needed only once):
        ln -s "#{opt_prefix}/Disk Analyzer Lite.app" /Applications/

      For complete scans, allow it under
      System Settings > Privacy & Security > Full Disk Access.
    EOS
  end

  test do
    assert_predicate prefix/"Disk Analyzer Lite.app/Contents/MacOS/disk-analyzer-lite", :executable?
    system "codesign", "--verify", "--strict", prefix/"Disk Analyzer Lite.app"
  end
end
