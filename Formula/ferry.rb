class Ferry < Formula
  desc "Sync folders between computers over Tailscale or SSH"
  homepage "https://github.com/kulichevskiy/ferry"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.4.0/ferry-v0.4.0-darwin-arm64.zip"
      sha256 "344f27c4079b8aed006a9049f4e9a3a80a34ef048a9670d55678efa6952dd2ed"
    end

    on_intel do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.4.0/ferry-v0.4.0-darwin-amd64.zip"
      sha256 "d833c02e05f1b6db3aaa56e7372c08c6096af92d636ecca4181f74b4930b40d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.4.0/ferry-v0.4.0-linux-arm64.zip"
      sha256 "ebb03cabe30aa53f873e2981e8ed9dd3ed9aeb45a46f8aabbcd9fcb12ee79796"
    end

    on_intel do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.4.0/ferry-v0.4.0-linux-amd64.zip"
      sha256 "7e8ef107dafd12c781485f0186b27fddc08c4fac0ea8c721e2130467f9163caf"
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
