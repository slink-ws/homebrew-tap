class Twofa < Formula
  desc "TOTP two-factor authentication CLI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.0"
  license "MIT"

  depends_on macos: ">= :monterey"

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-0.1.0-darwin-arm64.tar.gz"
      sha256 "64d69ab305d15700378e75654438add4d3ba08d9d198600329e56906ef52aa42"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-0.1.0-darwin-amd64.tar.gz"
      sha256 "687e8325b0bfbaeb30319471c01b3520f86aaa46fde623a3cac38cb1def83b28"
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
