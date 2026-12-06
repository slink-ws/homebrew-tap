class Twofa < Formula
  desc "TOTP two-factor authentication CLI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.3"
  license "MIT"

  depends_on macos: :monterey

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-0.1.3-darwin-arm64.tar.gz"
      sha256 "08e33356bced73e1f71871c1e7c69bbb0e5fcd7ec52900a1abedbca9a55b41b0"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-0.1.3-darwin-amd64.tar.gz"
      sha256 "2f9c9487a9acddc9fe572fd0a49369f7d061e6a16dedb3e47bb18c03c9955bf4"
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
