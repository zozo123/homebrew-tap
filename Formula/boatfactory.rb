class Boatfactory < Formula
  desc "Fix coding tasks in disposable Boat sandboxes"
  homepage "https://github.com/zozo123/boat-factory"
  license "MIT"
  version "12.6.0"

  on_macos do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.6.0/boatfactory-darwin-arm64"
      sha256 "6fbfad980647b1b9e690b897fa3b9db56705d8ac174623bbbd3337e88a0adecc"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.6.0/boatfactory-darwin-amd64"
      sha256 "3a97684865bda3aeb53ca369b3fe2586dee5324fade9efe846a324dd81da1607"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.6.0/boatfactory-linux-arm64"
      sha256 "a0881a16b7403228236e09381ea3829dbce68fc2768fb65101c29fc183c3a750"
    end
    on_intel do
      url "https://github.com/zozo123/boat-factory/releases/download/v12.6.0/boatfactory-linux-amd64"
      sha256 "8f3556ee3e43702cfde66ad4ce04965debd0505b642779e22855778d9e888085"
    end
  end

  def install
    bin.install Dir["boatfactory-*"].fetch(0) => "boatfactory"
  end

  test do
    assert_match "boatfactory v#{version}", shell_output("#{bin}/boatfactory version")
  end
end
