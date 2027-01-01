class Boatfactory < Formula
  desc "Fix coding tasks in disposable Boat sandboxes"
  homepage "https://github.com/zozo123/boat-factory"
  license "MIT"
  version "12.5.0"

  on_macos do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.5.0/boatfactory-darwin-arm64"
      sha256 "05cdefc6d6a438de94d53ba5ea62a88408be2050ebafd597e02211345489289b"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.5.0/boatfactory-darwin-amd64"
      sha256 "1da2cabb54eea14cde5c4f7545b96998bcc531f9915aac263bee2b21a6613ca6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.5.0/boatfactory-linux-arm64"
      sha256 "32738c28447bb2bbbc3a2e05ff77c36406a017018c3c98ea0443e5e62dad4702"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.5.0/boatfactory-linux-amd64"
      sha256 "3a23dd5db7ab5f50928c30e5546ab8001315e518d79c38ac2959facdffbc014a"
    end
  end

  def install
    bin.install Dir["boatfactory-*"].fetch(0) => "boatfactory"
  end

  test do
    assert_match "boatfactory v#{version}", shell_output("#{bin}/boatfactory version")
  end
end
