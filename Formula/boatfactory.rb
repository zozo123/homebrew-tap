class Boatfactory < Formula
  desc "Fix coding tasks in disposable Boat sandboxes"
  homepage "https://github.com/zozo123/boat-factory"
  license "MIT"
  version "12.6.1"

  on_macos do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.6.1/boatfactory-darwin-arm64"
      sha256 "317445acc8959c176cddd52a584b855edce33903284409221938ffab6a2f8aeb"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.6.1/boatfactory-darwin-amd64"
      sha256 "a3620031aa6be96fb8ebe3eef0c73092a5598976ead2bdd8969d1a6221957966"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.6.1/boatfactory-linux-arm64"
      sha256 "f836402abae868ef3f0c528068bb12af62bc0f4b9d83a3c2511931e76a08ab47"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.6.1/boatfactory-linux-amd64"
      sha256 "965345017ac32d20398974ba83c49b43e5354ad03459ae438120988915d8ed3c"
    end
  end

  def install
    bin.install Dir["boatfactory-*"].fetch(0) => "boatfactory"
  end

  test do
    assert_match "boatfactory v#{version}", shell_output("#{bin}/boatfactory version")
  end
end
