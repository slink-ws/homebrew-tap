class TwofaGui < Formula
  desc "TOTP two-factor authentication GUI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.2"
  license "MIT"

  depends_on macos: ">= :monterey"

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.2-darwin-arm64.tar.gz"
      sha256 "b6c69fff452249bfab3b3b2bec82cd3c5615a84b1b5ca64345dce76babcf4d61"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.2-darwin-amd64.tar.gz"
      sha256 "0121cbea9a095eafbd5cb5a315382cc257f5178c207de0b9fcdf012481aed176"
    end
  end

  def install
    bin.install "2fau"
  end

  test do
    assert_predicate bin/"2fau", :executable?
  end
end
