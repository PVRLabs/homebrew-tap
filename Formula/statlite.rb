class Statlite < Formula
  desc "Tiny self-hosted metrics dashboard for small servers"
  homepage "https://github.com/PVRLabs/statlite"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.9.1/statlite_0.9.1_darwin_arm64.tar.gz"
      sha256 "7438e33c102f3f31bb27294192231a3d31de11fe14696ef068fba60290dd3970"
    end

    on_intel do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.9.1/statlite_0.9.1_darwin_amd64.tar.gz"
      sha256 "7db346a992226c750758f218b47746cde86410639018a99b90ab5bf1444097a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.9.1/statlite_0.9.1_linux_arm64.tar.gz"
      sha256 "5d6056abf0440eacf45b9dd58d82499de08f5a2fb54ee03c261442c2f8f751e7"
    end

    on_intel do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.9.1/statlite_0.9.1_linux_amd64.tar.gz"
      sha256 "42433d24405f2ceae2cacbff5adc3d42ddfa9d81ff9eebb5c1c10ea0944d9f1e"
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
