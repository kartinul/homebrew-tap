class Manotify < Formula
  desc "Send native macOS notifications from the command line"
  homepage "https://github.com/kartinul/manotify"
  url "https://github.com/kartinul/manotify/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "e4508880890c041a0aa450189a85d213d8d644a9f01d7a431a6736c51d36bec0"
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
