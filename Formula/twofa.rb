class Twofa < Formula
  desc "TOTP two-factor authentication CLI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.0.2"
  license "MIT"

  depends_on macos: ">= :monterey"

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-0.1.0.2-darwin-arm64.tar.gz"
      sha256 "e3cd786151986701cbd7aa6b66a5e9b8423289d314e14861ce4095ddbb64315f"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-0.1.0.2-darwin-amd64.tar.gz"
      sha256 "75bd4ec42808b8f65e75c37a9d47a068c2d32a531baabc31247b5ce4d48cbe47"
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
