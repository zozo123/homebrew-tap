class Boatfactory < Formula
  desc "Fix coding tasks in disposable Boat sandboxes"
  homepage "https://github.com/zozo123/boat-factory"
  version "12.2.0"

  on_macos do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.2.0/boatfactory-darwin-arm64"
      sha256 "001a61fd0fbc072079cb115012833a9863e6b7a4c0e9b88058499917892bc96a"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.2.0/boatfactory-darwin-amd64"
      sha256 "66a68074ef7245176028bbb7e481eea5941ec3e49ee4cf09efd0ebba6f77dd88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.2.0/boatfactory-linux-arm64"
      sha256 "97a26f07dc26dca65f39e18fba72ad8b872990c9fc96d1912b6c8c67e28f41a8"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.2.0/boatfactory-linux-amd64"
      sha256 "e746783841bb3cb240d0bd38c466d8471a97d472914d7202bdc5aab5d09e5de3"
    end
  end

  def install
    bin.install Dir["boatfactory-*"].fetch(0) => "boatfactory"
  end

  test do
    assert_match "boatfactory v#{version}", shell_output("#{bin}/boatfactory version")
  end
end
