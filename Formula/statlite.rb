class Statlite < Formula
  desc "Tiny self-hosted metrics dashboard for small servers"
  homepage "https://github.com/PVRLabs/statlite"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.11.1/statlite_0.11.1_darwin_arm64.tar.gz"
      sha256 "986821ae6fd9ad3ea2466557f67d38c2885d4e81ee7bb2aeefebe9cb2f40fc11"
    end

    on_intel do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.11.1/statlite_0.11.1_darwin_amd64.tar.gz"
      sha256 "913d62305a8540eb55c9cad79aefefb82399a991c39140117876e255fbdca110"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.11.1/statlite_0.11.1_linux_arm64.tar.gz"
      sha256 "52ae36509b616818eb200b54b51ebdd6bf26be7d9f427df7d8cb06aeb7853365"
    end

    on_intel do
      url "https://github.com/PVRLabs/statlite/releases/download/v0.11.1/statlite_0.11.1_linux_amd64.tar.gz"
      sha256 "c2e27ee5588ebab73c18c72a9924bf165681740d3bcd1be545439546e5308deb"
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
