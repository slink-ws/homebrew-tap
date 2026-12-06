class Twofa < Formula
  desc "TOTP two-factor authentication CLI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.0.4"
  license "MIT"

  depends_on macos: ">= :monterey"

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-0.1.0.4-darwin-arm64.tar.gz"
      sha256 "a68e7f2074f498b8db21b2442c795b42a4625027d777e67306f62780d3dc1ce5"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-0.1.0.4-darwin-amd64.tar.gz"
      sha256 "87158c3057da752483ecf8ff1db74c2f7ab51de86790a0e046c51664465bcadd"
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
