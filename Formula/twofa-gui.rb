class TwofaGui < Formula
  desc "TOTP two-factor authentication GUI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.0"
  license "MIT"

  depends_on macos: ">= :monterey"

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.0-darwin-arm64.tar.gz"
      sha256 "cf002fa44c55f21a99656b55c6064cdeae07b2bf07b8f6483a6b3887d8f48a9b"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-gui-0.1.0-darwin-amd64.tar.gz"
      sha256 "c7c11b1bbdb9e1d4fe3079befe7d039bd11607bb751fde8250e0788ad6a4f202"
    end
  end

  def install
    bin.install "2fau"
  end

  test do
    assert_predicate bin/"2fau", :executable?
  end
end
