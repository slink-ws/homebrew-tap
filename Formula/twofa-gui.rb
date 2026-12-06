class TwofaGui < Formula
  desc "TOTP two-factor authentication GUI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.3.2"
  license "MIT"

  depends_on macos: :monterey

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.3.2-darwin-arm64.tar.gz"
      sha256 "0332e0f0b394b1aec1fb7d5a9ad9c44e5e576b25991c17568698078e679e14af"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.3.2-darwin-amd64.tar.gz"
      sha256 "50dd4b665e6498df0a4e2eec2413f19950e74410912bf94a86630d3d5ec8734d"
    end
  end

  def install
    bin.install "2fau"
  end

  test do
    assert_predicate bin/"2fau", :executable?
  end
end
