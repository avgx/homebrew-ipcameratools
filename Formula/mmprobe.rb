class Mmprobe < Formula
  desc "Probe RTSP and MP4 streams with detailed diagnostics"
  homepage "https://github.com/avgx/MMKit"
  url "https://github.com/avgx/homebrew-ipcameratools/releases/download/mmprobe-v0.11.1/mmprobe-0.11.1-macos-universal.tar.gz"
  sha256 "573d5485ba0267221c0a2cf0ca6d23c00a0c9b3a69bda862a80cc0327257e854"
  license "MIT"

  depends_on :macos

  def install
    bin.install "mmprobe"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/mmprobe --help")
  end
end
