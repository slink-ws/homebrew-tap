class TwofaGui < Formula
  desc "TOTP two-factor authentication GUI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.1"
  license "MIT"

  depends_on macos: ">= :monterey"

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.1-darwin-arm64.tar.gz"
      sha256 "dcf9ce35648d6e9e0ba81f06202c8c8d2ac2841278e6c5d029381735499326e4"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.1-darwin-amd64.tar.gz"
      sha256 "de9941a6f69bf9a794b2f1c20b85956835a393bca97b27a53afb059da2e25e21"
    end
  end

  def install
    bin.install "2fau"
  end

  test do
    assert_predicate bin/"2fau", :executable?
  end
end
