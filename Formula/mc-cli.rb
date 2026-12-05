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
  version "0.10.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.10.0/mc-cli_0.10.0_darwin_arm64.tar.gz"
      sha256 "12ecc66408a590b4b22ba47619dded2adf1bc522ba6057991b86be8fde0b2dc9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.10.0/mc-cli_0.10.0_darwin_amd64.tar.gz"
      sha256 "36b6bc8e027935105843d3b110ad72152d1cb14becfcfc4ad0ae416b4f0c5de8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.10.0/mc-cli_0.10.0_linux_arm64.tar.gz"
      sha256 "87e700a5b5db5abc030fa5630e3031e3beb0be3c1ea2b82d02c4a4dc6e6aa6ee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.10.0/mc-cli_0.10.0_linux_amd64.tar.gz"
      sha256 "56035d33e874941e8b6373ee51446cb5b86afcec7d3acbccfdd90d63306d1768"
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
