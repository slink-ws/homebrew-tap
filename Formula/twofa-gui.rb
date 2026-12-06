class TwofaGui < Formula
  desc "TOTP two-factor authentication GUI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.0.4"
  license "MIT"

  depends_on macos: ">= :monterey"

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.0.4-darwin-arm64.tar.gz"
      sha256 "28640ce1f782c58c70e98da7f4bc051dfb05c160ae1e53436bd97ccef5479e68"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.0.4-darwin-amd64.tar.gz"
      sha256 "d9f97a644aeac0dea5b8ebbd0bc5f36f6605121d2e3403059f9988b24afeaa61"
    end
  end

  def install
    bin.install "2fau"
  end

  test do
    assert_predicate bin/"2fau", :executable?
  end
end
