class Flick < Formula
  desc "Move files from Flick on iPhone to a Mac terminal"
  homepage "https://flick.gdlabs.xyz/cli"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/probees1492/flick-cli-releases/releases/download/v1.0.0/flick_1.0.0_darwin_arm64.zip"
      sha256 "f3a5040aca8a2e59aac1d64e9ee9ea2ffab4f0bd355dd8b18e0b2c3077ceb144"
    else
      url "https://github.com/probees1492/flick-cli-releases/releases/download/v1.0.0/flick_1.0.0_darwin_amd64.zip"
      sha256 "e9d79013f38767907dfd7256d6dc73aaf81a258e098e2fa45c8e7fd3d56cfd43"
    end
  end

  depends_on macos: :monterey

  def install
    bin.install "flick"
  end

  test do
    system "codesign", "--verify", "--strict", bin/"flick"
    assert_match "flick 1.0.0", shell_output("#{bin}/flick --version")
    assert_match "share/relay-v1", shell_output("#{bin}/flick version")
  end
end
