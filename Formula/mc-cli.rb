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
  version "0.9.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.9.0/mc-cli_0.9.0_darwin_arm64.tar.gz"
      sha256 "84f87c300b67509d2356208278289ae1d9a2c46b4ff776a584149de8dcc7163c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.9.0/mc-cli_0.9.0_darwin_amd64.tar.gz"
      sha256 "b1ff6034280aef25e87850344712fe6dea8d883e5786ac2e0ad8561c19053ef7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.9.0/mc-cli_0.9.0_linux_arm64.tar.gz"
      sha256 "031e549e5eff35cb7a205b631245499e6c6c0618cbe79e1d2fe02bf995567e8d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hugeai-inc/homebrew-tap/releases/download/mc-cli%2Fv0.9.0/mc-cli_0.9.0_linux_amd64.tar.gz"
      sha256 "b50486ebb30ad24fa442db2bf384d74b24962992d022771a7eb8ae58ed8a997d"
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
