class Ferry < Formula
  desc "Sync folders between computers over Tailscale or SSH"
  homepage "https://github.com/kulichevskiy/ferry"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.1.2/ferry-v0.1.2-darwin-arm64.zip"
      sha256 "8c727d61f6b3fad4c12b785b27d31524763d5006246b9aa90e9fc7ffae3f4b48"
    end

    on_intel do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.1.2/ferry-v0.1.2-darwin-amd64.zip"
      sha256 "d813e984087a517ea074b893e7cf402b5b70c821814dbd4af0ac6015b16f1cb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.1.2/ferry-v0.1.2-linux-arm64.zip"
      sha256 "fe706eb5bc125736a9c003cec5fc41d84bb216c5f797206fe2a391117238d781"
    end

    on_intel do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.1.2/ferry-v0.1.2-linux-amd64.zip"
      sha256 "5b1d30b981d5eb79d5c3e4e03dfb8ae84cceb0b357cd49d4b7beb7d5e459b74e"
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
