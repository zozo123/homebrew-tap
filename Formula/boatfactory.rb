class Boatfactory < Formula
  desc "Fix coding tasks in disposable Boat sandboxes"
  homepage "https://github.com/zozo123/boat-factory"
  version "12.0.0"

  on_macos do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.0.0/boatfactory-darwin-arm64"
      sha256 "9c223ee5636f2d78d24e158f51413ddcd622e93292fec9881913dd20efac90e0"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.0.0/boatfactory-darwin-amd64"
      sha256 "19c652d42c7097707ee08fffd43473b2ea96799ad42abef8083cb4ce06f2646d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.0.0/boatfactory-linux-arm64"
      sha256 "ff2e11b9f032341a3022a54bb92e0eb6b3a3a10c9ec1affa4f2797611de9565c"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.0.0/boatfactory-linux-amd64"
      sha256 "be6aeab512b30adab0cb9e3cd2e25523e54a792108e7f3eabeebcccce649659d"
    end
  end

  def install
    bin.install Dir["boatfactory-*"].fetch(0) => "boatfactory"
  end

  test do
    assert_match "boatfactory v#{version}", shell_output("#{bin}/boatfactory version")
  end
end
