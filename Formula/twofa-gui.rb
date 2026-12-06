class TwofaGui < Formula
  desc "TOTP two-factor authentication GUI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.3"
  license "MIT"

  depends_on macos: :monterey

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.3-darwin-arm64.tar.gz"
      sha256 "423373628cc7fb42761b899fc3c01d8c059de050d591d1fc19a8c59c82d9a94f"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.3-darwin-amd64.tar.gz"
      sha256 "0ae193d6113b71ef5cd50e97c35b3c369728c52b5e4e2b616f9ab1974648da36"
    end
  end

  def install
    bin.install "2fau"
  end

  test do
    assert_predicate bin/"2fau", :executable?
  end
end
