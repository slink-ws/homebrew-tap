class Twofa < Formula
  desc "TOTP two-factor authentication CLI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.1.2"
  license "MIT"

  depends_on macos: ">= :monterey"

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-0.1.1.2-darwin-arm64.tar.gz"
      sha256 "97a89cac23bc11bcedd65504f3bd91e911005c864a348961896701b61af927d1"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-0.1.1.2-darwin-amd64.tar.gz"
      sha256 "980b5c4c123777e0d0d952dadf54171e3fac1cfa77f58e75314903d4f84f5481"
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
