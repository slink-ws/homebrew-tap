class Twofa < Formula
  desc "TOTP two-factor authentication CLI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.2"
  license "MIT"

  depends_on macos: ">= :monterey"

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-0.1.2-darwin-arm64.tar.gz"
      sha256 "fddf85863d3cc8b407c5ae82d045e7b8c0aa0d981cf4657419df99a27c77ba20"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-0.1.2-darwin-amd64.tar.gz"
      sha256 "a2f8b3b085a8f16ed3b66b2750bea43fbb4d8434f93f41bea5dffa6954ddc1ee"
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
