class Pinel < Formula
  desc "Lightweight code editor built with Rust"
  homepage "https://github.com/kashsuks/Pinel"
  if Hardware::CPU.arm?
    url "https://github.com/kashsuks/Pinel/releases/download/v0.12.0/pinel-macos-arm64"
    sha256 "ae82fc08b2a6699837e4efa4cf09acf9964deda46f477676c29f0e9a500fac46"
  else
    url "https://github.com/kashsuks/Pinel/releases/download/v0.12.0/pinel-macos-x86_64"
    sha256 "eefaa56b827774ecec7004a523409bcf83e3c31697612377de3790a15c434cad"
  end
  license "GPL-3.0-only"

  depends_on :macos

  def install
    asset = Hardware::CPU.arm? ? "pinel-macos-arm64" : "pinel-macos-x86_64"
    bin.install asset => "pinel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pinel --version")
  end
end
