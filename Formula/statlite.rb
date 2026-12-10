class Statlite < Formula
  desc "Tiny self-hosted metrics dashboard for small servers"
  homepage "https://github.com/PVRLabs/statlite"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.10.0/statlite_0.10.0_darwin_arm64.tar.gz"
      sha256 "01296cd89a5e653387728cbc243ec74f09bda80c36eaf444e59386abedb5b67f"
    end

    on_intel do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.10.0/statlite_0.10.0_darwin_amd64.tar.gz"
      sha256 "dd32d7e1570c1f8eec278ff9ef15075b36c7649ecca70fd8ff86abed4d29da0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.10.0/statlite_0.10.0_linux_arm64.tar.gz"
      sha256 "d86c3bb9b1f54adaa5b308b619833dcc537bedd72822b2600f7b17e4cfde2110"
    end

    on_intel do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.10.0/statlite_0.10.0_linux_amd64.tar.gz"
      sha256 "e16189eb40c979f7dacf40c98be43200ac1246dbf7b1a4e8751d5f79c123893a"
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
