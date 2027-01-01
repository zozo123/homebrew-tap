class Boatfactory < Formula
  desc "Fix coding tasks in disposable Boat sandboxes"
  homepage "https://github.com/zozo123/boat-factory"
  version "12.4.0"

  on_macos do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.4.0/boatfactory-darwin-arm64"
      sha256 "c935dbfe976982c1fdd89438fc3e1e9aff230bd6d3e3a17be87ce44f24b0a337"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.4.0/boatfactory-darwin-amd64"
      sha256 "5012edf66120c8d5bcb69d8474f958f79b3662dc3923d93b7374af62c65d8a6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.4.0/boatfactory-linux-arm64"
      sha256 "71ee03965aff9e3f402bb25f78f5710eaae3333788159781c59aba08d90c0f69"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.4.0/boatfactory-linux-amd64"
      sha256 "d28bb887c1ad0daf21320ed0f4131ca20ea5e6f71e281a9ec17c2cc36171abf9"
    end
  end

  def install
    bin.install Dir["boatfactory-*"].fetch(0) => "boatfactory"
  end

  test do
    assert_match "boatfactory v#{version}", shell_output("#{bin}/boatfactory version")
  end
end
