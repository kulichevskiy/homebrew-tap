class Ferry < Formula
  desc "Sync folders between computers over Tailscale or SSH"
  homepage "https://github.com/kulichevskiy/ferry"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.3.0/ferry-v0.3.0-darwin-arm64.zip"
      sha256 "7b1c97c51c1306d47503dd3c0c50d3663b23a7b7e1fd0def94d07dfe3b75f1ce"
    end

    on_intel do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.3.0/ferry-v0.3.0-darwin-amd64.zip"
      sha256 "82161023377261aedf2aa9fc8ec45cb2e7d0d0208eb15cc1d5b43c07a27065f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.3.0/ferry-v0.3.0-linux-arm64.zip"
      sha256 "e4a10c23259ed4a694421f40a548375618e88f0ddd25f2c15a0852543cd0bfed"
    end

    on_intel do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.3.0/ferry-v0.3.0-linux-amd64.zip"
      sha256 "934bb8e0214c4c9c0890eefa943df65b706299f7adfad91a6bdab99921219047"
    end
  end

  def install
    bin.install "ferry"
    doc.install "THIRD_PARTY.txt"
  end

  test do
    assert_includes shell_output("#{bin}/ferry version --json"), "v#{version}"
  end
end
