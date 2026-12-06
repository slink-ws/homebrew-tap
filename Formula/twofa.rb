class Twofa < Formula
  desc "TOTP two-factor authentication CLI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.1"
  license "MIT"

  depends_on macos: ">= :monterey"

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-0.1.1-darwin-arm64.tar.gz"
      sha256 "4885e1252d1013811d2473e7ba7f54f9e03013238ebb1ef06acd170c9632e6a2"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-0.1.1-darwin-amd64.tar.gz"
      sha256 "29c94d89ed9dc91215c7143fb92c9ae577ea3e822ee446b1b70fda66587026d4"
    end
  end

  def install
    bin.install "2fa"
    man1.install "2fa.1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/2fa --version")
  end
end
