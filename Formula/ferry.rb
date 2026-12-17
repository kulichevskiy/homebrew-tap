class Ferry < Formula
  desc "Sync folders between computers over Tailscale or SSH"
  homepage "https://github.com/kulichevskiy/ferry"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.2.0/ferry-v0.2.0-darwin-arm64.zip"
      sha256 "baa3f19dd9dcc200896de074090dc84bdcc3938fd55ca56fbf9f1ebad061c0ea"
    end

    on_intel do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.2.0/ferry-v0.2.0-darwin-amd64.zip"
      sha256 "43a00c686498cea0d90a804ee91f5c6c29a07a92dea6e0fcf3adc51f11d35ccd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.2.0/ferry-v0.2.0-linux-arm64.zip"
      sha256 "2fcc7eef9f0eaca4ceacd6f5c0e61be270565612fab9390034666284262a4996"
    end

    on_intel do
      url "https://github.com/kulichevskiy/ferry/releases/download/v0.2.0/ferry-v0.2.0-linux-amd64.zip"
      sha256 "4f92e364ef8c89f73f2fa4c6c171d8910b745e0fae81990ce600cacac052ce99"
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
