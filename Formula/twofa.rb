class Twofa < Formula
  desc "TOTP two-factor authentication CLI"
  homepage "https://github.com/mvkvl/2fa"
  version "0.1.3.2"
  license "MIT"

  depends_on macos: :monterey

  on_macos do
    on_arm do
      url "https://tap.slink.ws/2fa/2fa-0.1.3.2-darwin-arm64.tar.gz"
      sha256 "4f6ee75d168dd01014f7f20ce483bf6796ded55022e6b760809cc33b371d4dd0"
    end

    on_intel do
      url "https://tap.slink.ws/2fa/2fa-0.1.3.2-darwin-amd64.tar.gz"
      sha256 "8d95387b50e9522ea8e2f2520e71eefcbb69974f81fb497f458519267b8799b9"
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
