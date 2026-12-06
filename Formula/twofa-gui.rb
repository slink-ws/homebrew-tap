class TwofaGui < Formula
  desc "TOTP two-factor authentication GUI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.1.2"
  license "MIT"

  depends_on macos: ">= :monterey"

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.1.2-darwin-arm64.tar.gz"
      sha256 "f1c84cf5e3033db810689a32432e5d7b23bc670cbaa222ed4541784aaff3d396"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.1.2-darwin-amd64.tar.gz"
      sha256 "8b7e0b539b0f44eda294405d76651d3b63b8bb2599865ab5b3c88cd23a581ca3"
    end
  end

  def install
    bin.install "2fau"
  end

  test do
    assert_predicate bin/"2fau", :executable?
  end
end
