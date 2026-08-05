class Wellnote < Formula
  desc "Move files from Wellnote on iPhone to a Mac terminal"
  homepage "https://www.wellnote.io"
  version "1.0.0"

  # NOTE: These URLs target the FIRST wellnote-named release of the renamed
  # wellnote-cli-releases repository. That release has not been published yet, so this
  # formula is not installable until it exists and the sha256 values below are
  # replaced with the real checksums from its SHA256SUMS.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/probees1492/wellnote-cli-releases/releases/download/v1.0.0/wellnote_1.0.0_darwin_arm64.zip"
      # TODO: update sha256 after first wellnote release
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/probees1492/wellnote-cli-releases/releases/download/v1.0.0/wellnote_1.0.0_darwin_amd64.zip"
      # TODO: update sha256 after first wellnote release
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  depends_on macos: :monterey

  def install
    bin.install "wellnote"
  end

  test do
    system "codesign", "--verify", "--strict", bin/"wellnote"
    assert_match "wellnote 1.0.0", shell_output("#{bin}/wellnote --version")
    assert_match "share/relay-v1", shell_output("#{bin}/wellnote version")
  end
end
