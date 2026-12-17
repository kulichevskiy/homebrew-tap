"""Generate the Ferry formula from a signed release manifest."""
import re
import subprocess
import sys
import tempfile
from pathlib import Path

FORMULA = Path("Formula/ferry.rb")
DOWNLOAD = "https://github.com/kulichevskiy/ferry/releases/download"


def render(tag, directory):
    if not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
        raise ValueError("Expected a stable version")
    manifest = (directory / "SHA256SUMS").read_bytes()
    subprocess.run(["ssh-keygen", "-Y", "verify", "-I", "ferry", "-n", "ferry-release",
                    "-f", "allowed_signers", "-s", directory / "SHA256SUMS.sig"],
                   input=manifest, check=True)
    lines = manifest.decode("ascii").splitlines()
    result = f'''class Ferry < Formula
  desc "Sync folders between computers over Tailscale or SSH"
  homepage "https://github.com/kulichevskiy/ferry"
  version "{tag[1:]}"
  license "MIT"
'''
    for os_name, platform in [("macos", "darwin"), ("linux", "linux")]:
        result += f"\n  on_{os_name} do\n"
        for cpu, arch in [("arm", "arm64"), ("intel", "amd64")]:
            archive = f"ferry-{tag}-{platform}-{arch}.zip"
            matches = [line[:64] for line in lines if line[64:] == "  " + archive]
            if len(matches) != 1 or not re.fullmatch("[0-9a-f]{64}", matches[0]):
                raise ValueError(f"Missing or ambiguous checksum for {archive}")
            if cpu == "intel":
                result += "\n"
            result += f'''    on_{cpu} do
      url "{DOWNLOAD}/{tag}/{archive}"
      sha256 "{matches[0]}"
    end
'''
        result += "  end\n"
    return result + '''
  def install
    bin.install "ferry"
    doc.install "THIRD_PARTY.txt"
  end

  test do
    assert_includes shell_output("#{bin}/ferry version --json"), "v#{version}"
  end
end
'''


def update(tag):
    if not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
        raise ValueError("Expected a stable version")
    if FORMULA.exists():
        current = re.search(r'^  version "([0-9.]+)"$', FORMULA.read_text(), re.M)[1]
        if current == tag[1:]:
            return
        if tuple(map(int, current.split("."))) > tuple(map(int, tag[1:].split("."))):
            raise ValueError("Refusing to downgrade the formula")
    with tempfile.TemporaryDirectory() as work:
        for name in ("SHA256SUMS", "SHA256SUMS.sig"):
            subprocess.run(["curl", "-q", "-fsSL", "--proto", "=https", "--retry", "3",
                            f"{DOWNLOAD}/{tag}/{name}", "-o", Path(work) / name], check=True)
        formula = render(tag, Path(work))
    FORMULA.parent.mkdir(exist_ok=True)
    FORMULA.write_text(formula)


if __name__ == "__main__":
    update(sys.argv[1])
