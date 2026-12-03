# Homebrew formula for mc-cli, the Mission Control command-line (the `mc` command).
# Prebuilt binaries; not built from source. Install:
#
#   brew tap hugeai-inc/tap
#   brew install mc-cli
#
# The tap repository is hugeai-inc/homebrew-tap (Homebrew's "hugeai-inc/tap").
# Archives are published on this public repository because hugeai-inc/mission-control is private.
# Written by the mc-cli release job (hugeai-inc/mission-control, scripts/release-mc-cli.sh tap-formula).
class McCli < Formula
  desc "Run a hundred agents like you run one: the Mission Control command-line"
  homepage "https://github.com/hugeai-inc/mission-control"
  version "0.8.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.8.0/mc-cli_0.8.0_darwin_arm64.tar.gz"
      sha256 "f161594df2932f48c5eb7a65de5a63089ec647ba8947b3446979b9922305d94d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.8.0/mc-cli_0.8.0_darwin_amd64.tar.gz"
      sha256 "fd679a51e2b3aa5e1f00b7e61fc7fc77bc392010e1e6f5cacf1722f416dc9ba6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.8.0/mc-cli_0.8.0_linux_arm64.tar.gz"
      sha256 "8fb02e60cf2f4111d4bf31c6d80630d008b4aa449ba2d56c02941cd704b90b8b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.8.0/mc-cli_0.8.0_linux_amd64.tar.gz"
      sha256 "3e30ad0cee7cfa1bb7391fd28241ad230d297a1dc61f49fd3b6220d8b504742a"
    end
  end

  conflicts_with "midnight-commander", because: "both install an `mc` binary"

  def install
    bin.install "mc"
    generate_completions_from_executable(bin/"mc", shell_parameter_format: :cobra)
  end

  test do
    assert_match "mc-cli #{version}", shell_output("#{bin}/mc version --plain")
    assert_match '"ok": true', shell_output("#{bin}/mc config --json")
    assert_match "unknown command", shell_output("#{bin}/mc nope --plain 2>&1", 1)
  end
end
