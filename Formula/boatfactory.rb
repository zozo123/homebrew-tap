class Boatfactory < Formula
  desc "Fix coding tasks in disposable Boat sandboxes"
  homepage "https://github.com/zozo123/boat-factory"
  version "12.3.0"

  on_macos do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.3.0/boatfactory-darwin-arm64"
      sha256 "fed8ab3eb433d867322af496dd1d61c70f425849b52aaf022533ec1056fd5238"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.3.0/boatfactory-darwin-amd64"
      sha256 "0d5410de16d0c747444082bb2b29fcc6efcc1cc7887ec69f31881549bc18b522"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.3.0/boatfactory-linux-arm64"
      sha256 "bfa7a8c34bd9017f08539beb34b1600251cfde76392d168869c433b932a74af4"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.3.0/boatfactory-linux-amd64"
      sha256 "a6c08fa5827a2001f4fcf5e409fede15ed9b6a6abcaefc49c6ddaa66bfe1119d"
    end
  end

  def install
    bin.install Dir["boatfactory-*"].fetch(0) => "boatfactory"
  end

  test do
    assert_match "boatfactory v#{version}", shell_output("#{bin}/boatfactory version")
  end
end
