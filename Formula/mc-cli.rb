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
  version "0.11.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.11.0/mc-cli_0.11.0_darwin_arm64.tar.gz"
      sha256 "e054e75816b8a679d3d79d39b1c2a0bec6746821d64b3275aa767f2b6c1f378c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.11.0/mc-cli_0.11.0_darwin_amd64.tar.gz"
      sha256 "cc67e526e387bd518aeaadb57efe3e04b3b1a801065e5835cfc4e461e83050e5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.11.0/mc-cli_0.11.0_linux_arm64.tar.gz"
      sha256 "6543ce5842515bb7d43bcb27d5e96134c1e3053e19bc0369d9bd78cb6c75047e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.11.0/mc-cli_0.11.0_linux_amd64.tar.gz"
      sha256 "d990a44e37dd751fadb28d889b16bcbe2e4c087f5fc56a11e1e0b5d187de8fca"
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
