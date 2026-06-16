class Fil < Formula
  desc "The thread to your terminals — access Mac terminal sessions from your iPhone"
  homepage "https://fil.sh"
  url "https://github.com/Remenby31/fil/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "010ac4c41e5e98351115bc36a1c7d0c6a54162eef803d8ba788c8cf3ece98ae8"
  license "MIT"
  head "https://github.com/Remenby31/fil.git", branch: "main"

  depends_on "rust" => :build
  depends_on "protobuf" => :build

  def install
    system "cargo", "build", "--release", "-p", "fil-daemon"
    bin.install "target/release/fil"
  end

  def caveats
    <<~EOS
      To get started, run:
        fil setup --hub https://YOUR_HUB_URL

      Then run fil in any terminal:
        fil

      For more info: https://github.com/Remenby31/fil
    EOS
  end

  test do
    assert_match "fil v#{version}", shell_output("#{bin}/fil version")
  end
end
