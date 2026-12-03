# Written by scripts/homebrew-formula.sh in github.com/bayshores/und.
# Each release of und replaces this file: do not change it by hand.
class Und < Formula
  desc "Exact map of your codebase, read from the code with tree-sitter"
  homepage "https://github.com/bayshores/und"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.2.1/und-aarch64-apple-darwin"
      sha256 "051332dccb7e8ad8119c9c3ca2f23523210323c0ada1573dad4907ea660344f1"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.2.1/und-x86_64-apple-darwin"
      sha256 "fc813888b904a93efd7e4ea02c1e35831dee16b4cd7ca9a2b71db26431f14771"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.2.1/und-aarch64-unknown-linux-gnu"
      sha256 "c006011fd2ba073331b7297b7d22e9c921237428017e23b3e3a8f5d8fff643b3"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.2.1/und-x86_64-unknown-linux-gnu"
      sha256 "4f5e69385d08e935b2018b820d49cf1bfc6849e75fbf5be5445234df0e632821"
    end
  end

  def install
    bin.install Dir["und-*"].first => "und"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/und --version")
  end
end
