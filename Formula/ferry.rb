class Ferry < Formula
  desc "Sync folders between computers over Tailscale or SSH"
  homepage "https://github.com/kulichevskiy/ferry"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.3.1/ferry-v0.3.1-darwin-arm64.zip"
      sha256 "0ec9f8f31bc980b973b78c1627b4aead1de5b7ce20a8e3e0e3130c7648baf91f"
    end

    on_intel do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.3.1/ferry-v0.3.1-darwin-amd64.zip"
      sha256 "199d99e9d446d754f0441d33b243982b6efe335f6d0fdfd90f53937f4ecf7915"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.3.1/ferry-v0.3.1-linux-arm64.zip"
      sha256 "35485e7a98faa3ecc275184206cedf9282d540f6c95be7060f8a633722ec9ae7"
    end

    on_intel do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.3.1/ferry-v0.3.1-linux-amd64.zip"
      sha256 "d3ec87f94367eb3a1706af963f02375810856a6d790d62da7c316c3ee034b013"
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
