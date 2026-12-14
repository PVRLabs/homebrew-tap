class Statlite < Formula
  desc "Tiny self-hosted metrics dashboard for small servers"
  homepage "https://github.com/PVRLabs/statlite"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.11.0/statlite_0.11.0_darwin_arm64.tar.gz"
      sha256 "53b0fc572caeab6f3b402f2594f82812bfced191038d15acbfd4ee74f671487f"
    end

    on_intel do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.11.0/statlite_0.11.0_darwin_amd64.tar.gz"
      sha256 "1e18d291f322d276b6887e7cfe89f0788c5ef55e8302fea42ac37bfc69d95d8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.11.0/statlite_0.11.0_linux_arm64.tar.gz"
      sha256 "27ff6a23947459bad9085d375d137554d0245e62a41793aba460c253d2e05a3a"
    end

    on_intel do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.11.0/statlite_0.11.0_linux_amd64.tar.gz"
      sha256 "3dd2378686b3f1c7a29851065dd432fa647dfdd6affe696a43b30ca93153c07b"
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
