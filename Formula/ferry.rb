class Ferry < Formula
  desc "Sync folders between computers over Tailscale or SSH"
  homepage "https://github.com/kulichevskiy/ferry"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.1.1/ferry-v0.1.1-darwin-arm64.zip"
      sha256 "7c9487c6341b85bd3a20ca1a30af751d1dd6f774c60fc861ec7f38b168931032"
    end

    on_intel do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.1.1/ferry-v0.1.1-darwin-amd64.zip"
      sha256 "fe04cc8b60e9b90a5544f6102cbfaa0d2e76771ccf4d56ebaaf23882a6fd1692"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.1.1/ferry-v0.1.1-linux-arm64.zip"
      sha256 "eeb645d8bb372eb97fb0b655da1763d68714ab72a97d8715e28c5da99c0ec780"
    end

    on_intel do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.1.1/ferry-v0.1.1-linux-amd64.zip"
      sha256 "e027c5ad9ebb447f3170455f48ddf9294f55e12496a879a8d4ab542f2efeffcc"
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
