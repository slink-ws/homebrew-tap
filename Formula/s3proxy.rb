class S3proxy < Formula
  desc "Authenticating S3 gateway for Mattermost media"
  homepage "https://github.com/slink-ws/s3proxy"
  version "0.1.0"
  license "MIT"

  depends_on macos: :monterey

  on_macos do
    on_arm do
      url "https://tap.slink.ws/s3proxy/s3proxy-0.1.0-darwin-arm64.tar.gz"
      sha256 "dcb4aff9136187bb47fc05235d472680351b9eaabb2128856dc03807db8d49d0"
    end

    on_intel do
      url "https://tap.slink.ws/s3proxy/s3proxy-0.1.0-darwin-amd64.tar.gz"
      sha256 "09058cc377465df2b6b263199ca2be8b95ea206b73b13b76afe27e065d97bdcc"
    end
  end

  def install
    bin.install "s3proxy"
  end

  test do
    assert_predicate bin/"s3proxy", :executable?
  end
end
