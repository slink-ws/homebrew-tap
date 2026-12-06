class TwofaGui < Formula
  desc "TOTP two-factor authentication GUI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.0.2"
  license "MIT"

  depends_on macos: ">= :monterey"

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.0.2-darwin-arm64.tar.gz"
      sha256 "1d9f7384688441f8d8624bffd85b6670ce185a28341017db2f4da9954a7cc9d6"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.0.2-darwin-amd64.tar.gz"
      sha256 "f389447285ac66cd1925a02358adc65a4a2c8846c3e744eb6eaa3d19cbd015ec"
    end
  end

  def install
    bin.install "2fau"
  end

  test do
    assert_predicate bin/"2fau", :executable?
  end
end
