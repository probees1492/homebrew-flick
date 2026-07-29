class Flick < Formula
  desc "Move files from Flick on iPhone to a Mac terminal"
  homepage "https://flick.gdlabs.xyz/cli"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/probees1492/flick-cli-releases/releases/download/v0.1.0/flick_0.1.0_darwin_arm64.tar.gz"
      sha256 "5723d1535fb3ff9df19e6bc168696a46b6c81ab35edd74fb905192b8fb6dcb26"
    else
      url "https://github.com/probees1492/flick-cli-releases/releases/download/v0.1.0/flick_0.1.0_darwin_amd64.tar.gz"
      sha256 "9e8efab1b60ab2bac97e440ac8fa09c53c4cd905963433dd655ce2bf1c08bbaf"
    end
  end

  depends_on macos: :monterey

  def install
    bin.install "flick"
  end

  test do
    assert_match "flick 0.1.0", shell_output("#{bin}/flick --version")
    assert_match "share/relay-v1", shell_output("#{bin}/flick version")
  end
end
