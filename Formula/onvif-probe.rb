class OnvifProbe < Formula
  desc "Discover and inspect ONVIF cameras from the command-line"
  homepage "https://github.com/avgx/OnvifThings"
  url "https://github.com/avgx/homebrew-ipcameratools/releases/download/onvif-probe-v0.6.0/onvif-probe-0.6.0-macos-universal.tar.gz"
  sha256 "bf1fc5d2d41415a22b7dc7de0e990c1bb4b1afdca00c069b34850c3a595e024e"
  license :cannot_represent

  depends_on :macos
  depends_on "mmprobe"

  def install
    bin.install "onvif-probe"
  end

  test do
    assert_match "onvif-probe", shell_output("#{bin}/onvif-probe --help")
  end
end
