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
  version "0.14.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.14.0/mc-cli_0.14.0_darwin_arm64.tar.gz"
      sha256 "3c3e47bde7d0a9315b64c8037710c70df89f0360f01e641330aa98927eda8a04"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.14.0/mc-cli_0.14.0_darwin_amd64.tar.gz"
      sha256 "5f65319f7dd9572dcf01558db4f580947ced17c4e629241ae8dd711a36548078"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.14.0/mc-cli_0.14.0_linux_arm64.tar.gz"
      sha256 "9f2eb130e28d1cf386b3f9dc8df7733ee607da0d4b83fc557e61f85c549af613"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.14.0/mc-cli_0.14.0_linux_amd64.tar.gz"
      sha256 "8fa5ae0991f963c25b6c19dabe73c70eb9e3a72c4804a06776cd2fdc94170097"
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
