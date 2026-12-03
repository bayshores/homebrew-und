# Written by scripts/homebrew-formula.sh in github.com/bayshores/und.
# Each release of und replaces this file: do not change it by hand.
class Und < Formula
  desc "Exact map of your codebase, read from the code with tree-sitter"
  homepage "https://github.com/bayshores/und"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.2.0/und-aarch64-apple-darwin"
      sha256 "f5a65bb196099d96fd67d13d99fa9ec7c17a887f28ce386e8b275b549d648c6a"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.2.0/und-x86_64-apple-darwin"
      sha256 "b92066a1e3556334c50a6a43ef072df3d80473937aecb68ccbce78bfefa2f7cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.2.0/und-aarch64-unknown-linux-gnu"
      sha256 "f669b6124a51142c8ff81a6b3047ae540197a7c1be0e84afad4c6746ac1049f9"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.2.0/und-x86_64-unknown-linux-gnu"
      sha256 "68437878c6286237ce12ea8a64f0b0b466167085e948d372f4367a9a6f30d74c"
    end
  end

  def install
    bin.install Dir["und-*"].first => "und"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/und --version")
  end
end
