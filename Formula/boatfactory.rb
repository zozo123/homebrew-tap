class Boatfactory < Formula
  desc "Fix coding tasks in disposable Boat sandboxes"
  homepage "https://github.com/zozo123/boat-factory"
  version "12.1.0"

  on_macos do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.1.0/boatfactory-darwin-arm64"
      sha256 "d76275b22b01b82356ebcb11222bc746644a1485d7ccae8e01c77b90873ab941"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.1.0/boatfactory-darwin-amd64"
      sha256 "097123ac3f5e710ae4960e62b063f17285da0e606e6006aed7051e176aeb312e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.1.0/boatfactory-linux-arm64"
      sha256 "824c855d84cfb50ef72d3b0c0048aa7fb4e31650c15975fc72aa9ad6b1fca4a5"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.1.0/boatfactory-linux-amd64"
      sha256 "3465f24fefe5616abbd0177ec09559e99a993fa1a0ef63b72fc7c4dfff672a0c"
    end
  end

  def install
    bin.install Dir["boatfactory-*"].fetch(0) => "boatfactory"
  end

  test do
    assert_match "boatfactory v#{version}", shell_output("#{bin}/boatfactory version")
  end
end
