class Statlite < Formula
  desc "Tiny self-hosted metrics dashboard for small servers"
  homepage "https://github.com/PVRLabs/statlite"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.9.0/statlite_0.9.0_darwin_arm64.tar.gz"
      sha256 "ea68d42994f9acf975df1dc4dc594bd72c00168a13965f0baf930e307f67b3c8"
    end

    on_intel do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.9.0/statlite_0.9.0_darwin_amd64.tar.gz"
      sha256 "371d716817463a2c8a59c54f0392efb3f854ee1a9a60103668206757a6523022"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.9.0/statlite_0.9.0_linux_arm64.tar.gz"
      sha256 "9d8bb319a3807d114a34c42a62320856d66facde432834e4ac06734495106bb9"
    end

    on_intel do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.9.0/statlite_0.9.0_linux_amd64.tar.gz"
      sha256 "03dea3c84ed09e0eeebc1255cd9e9c2e0895a385555c7ec72c6db2fa0fbc6e65"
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
