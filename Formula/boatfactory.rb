class Boatfactory < Formula
  desc "Fix coding tasks in disposable Boat sandboxes"
  homepage "https://github.com/zozo123/boat-factory"
  license "MIT"
  version "12.5.1"

  on_macos do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.5.1/boatfactory-darwin-arm64"
      sha256 "d080f679f387af4820b1c411b134a00ae99586587dddd7d172e9115b432e3212"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.5.1/boatfactory-darwin-amd64"
      sha256 "71c59f2257f32ef3be7a3bb212acc190c165dac8019a60733afdfd3cfee06387"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.5.1/boatfactory-linux-arm64"
      sha256 "c0912a3b153b87f0cc3c68e5ed5e2ab4d438212df5ead99aecf331107b8ab0a3"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.5.1/boatfactory-linux-amd64"
      sha256 "350f0c7c206e13aa3a824ef256e6b2b50f0b14abfafcdb9cc3a98c29967eb29f"
    end
  end

  def install
    bin.install Dir["boatfactory-*"].fetch(0) => "boatfactory"
  end

  test do
    assert_match "boatfactory v#{version}", shell_output("#{bin}/boatfactory version")
  end
end
