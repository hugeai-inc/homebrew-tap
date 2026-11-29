# Homebrew formula for mc-cli, the Go mc client (docs/go-cli/PLAN.md §5, "Brew first"). The package is mc-cli; the
# command it installs is mc. (Homebrew's `mc` is Midnight Commander, hence the package name and conflicts_with.)
#
#   brew tap hugeai-inc/mission-control https://github.com/hugeai-inc/mission-control
#   brew install --HEAD hugeai-inc/mission-control/mc-cli
#
# It builds from source with Go, and Homebrew fetches the source with git, so your own GitHub sign-in is enough
# while this repository is private. Prebuilt bottles from the public hugeai-inc/homebrew-tap come later (PLAN §5.1).
# CI installs this formula on every change to it or to mc-go/ (.github/workflows/mc-go.yml).
class McCli < Formula
  desc "Run a hundred agents like you run one: the Mission Control command-line"
  homepage "https://github.com/hugeai-inc/mission-control"
  license :cannot_represent
  url "https://github.com/hugeai-inc/mission-control.git", tag: "mc-cli/v0.7.1", revision: "335479a606f7354990e1d17500954984e7bdd53a"
  version "0.7.1"
  head "https://github.com/hugeai-inc/mission-control.git", branch: "main"

  depends_on "go" => :build

  conflicts_with "midnight-commander", because: "both install an `mc` binary"

  def install
    cd "mc-go" do
      ldflags = "-s -w -X github.com/hugeai-inc/mission-control/mc-go/internal/buildinfo.Version=#{version}"
      system "go", "build", "-buildvcs=false", *std_go_args(output: bin/"mc", ldflags:), "./cmd/mc"
    end
    generate_completions_from_executable(bin/"mc", shell_parameter_format: :cobra)
  end

  test do
    assert_match "mc-cli #{version}", shell_output("#{bin}/mc version --plain")
    assert_match '"ok": true', shell_output("#{bin}/mc config --json")
    assert_match "unknown command", shell_output("#{bin}/mc nope --plain 2>&1", 1)
  end
end
