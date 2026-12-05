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
  version "0.13.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.13.0/mc-cli_0.13.0_darwin_arm64.tar.gz"
      sha256 "1a8fe5d9eab2b3e863e05a02794e23c29648ffdba5ed21bd0530b31014590c6b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.13.0/mc-cli_0.13.0_darwin_amd64.tar.gz"
      sha256 "be65b42b7af3ab8145800d9b982c169704baea12ffe300f002e55e104ee7f54a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.13.0/mc-cli_0.13.0_linux_arm64.tar.gz"
      sha256 "bcf9929d56a992f7669de13ad1ac7556e570223b2dab5663ef0166f9837cba5f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.13.0/mc-cli_0.13.0_linux_amd64.tar.gz"
      sha256 "03646e17c1ad5e2225c74308dcc0f29e610c870ded4f6c2e78da23dd922d6cf9"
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
