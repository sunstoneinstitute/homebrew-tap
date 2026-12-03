class CliTools < Formula
  desc "Sunstone Institute command-line tools"
  homepage "https://github.com/sunstoneinstitute/cli-tools"
  url "https://github.com/sunstoneinstitute/cli-tools/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "25e3fce008be0fa634efe7ec6ad152d7745792b0fa20121553a9849cccb8460c"
  head "https://github.com/sunstoneinstitute/cli-tools.git", branch: "main"

  # Bottles are poured by arch; brew falls back to an older-OS bottle of
  # the same arch on newer macOS, and to a source build if none match.
  bottle do
    root_url "https://github.com/sunstoneinstitute/cli-tools/releases/download/v0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "d325da5c2aab90b5001a4c1d8305cda660f34e673e4dbab6f226161f4e5e48be"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "7b705ed373481010fb9bc71f74c3cb4a6641dba0ff72efa9d1a9711adb8c204a"
  end

  depends_on "go" => :build

  def install
    # Homebrew already sandboxes the build, and SwiftPM cannot nest its own sandbox.
    system "make", "build", "SWIFT_FLAGS=--disable-sandbox"
    bin.install Dir["bin/*"]
  end

  test do
    assert_match "USAGE", shell_output("#{bin}/oidc-browser --help") if OS.mac?
  end
end
