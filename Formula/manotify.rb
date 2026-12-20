class Manotify < Formula
  desc "Send native macOS notifications from the command line"
  homepage "https://github.com/kartinul/manotify"
  url "https://github.com/kartinul/manotify/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "02a186f64f7d27448bbafb412aa75e2a66440f468413ebf1de4c869d77042327"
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
