class Manotify < Formula
  desc "Send native macOS notifications from the command line"
  homepage "https://github.com/kartinul/manotify"
  url "https://github.com/kartinul/manotify/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "96bdb407910c4d94cbbbea76f378e83cfd7e8cd296065dfc64e50f8a004e46a0"
  license "MIT"
  head "https://github.com/kartinul/manotify.git", branch: "main"

  depends_on macos: :ventura

  def install
    system "scripts/bundle.sh", prefix
    bin.write_exec_script prefix/"manotify.app/Contents/MacOS/manotify"
  end

  test do
    system "codesign", "--verify", prefix/"manotify.app"
    assert_match "nothing to send", shell_output("#{bin}/manotify --dry-run 2>&1", 64)
  end
end
