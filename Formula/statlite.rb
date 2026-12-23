class Statlite < Formula
  desc "Tiny self-hosted metrics dashboard for small servers"
  homepage "https://github.com/PVRLabs/statlite"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.11.2/statlite_0.11.2_darwin_arm64.tar.gz"
      sha256 "4d4c81a95a09b603106f58097049024330bc5c0d9098b3fb86d56e16e1c08f06"
    end

    on_intel do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.11.2/statlite_0.11.2_darwin_amd64.tar.gz"
      sha256 "c23ea8bdb139da1f0d1c25a2f20db19300ca8658f437a9294e6f25e2bb86b00a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.11.2/statlite_0.11.2_linux_arm64.tar.gz"
      sha256 "a0b15885b8c5a34164435aa01548e717718642c95a9db631b5052553d5a86094"
    end

    on_intel do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.11.2/statlite_0.11.2_linux_amd64.tar.gz"
      sha256 "e83522fb296eb1b538694063d789c3fb2eb1ba8e0afa9883b7aad628f659351a"
    end
  end

  def install
    bin.install "statlite"
  end

  test do
    output = shell_output("#{bin}/statlite --version")
    assert_match "statlite v#{version}", output
  end
end
