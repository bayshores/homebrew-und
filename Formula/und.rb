# Written by scripts/homebrew-formula.sh in github.com/bayshores/und.
# Each release of und replaces this file: do not change it by hand.
class Und < Formula
  desc "Exact map of your codebase, read from the code with tree-sitter"
  homepage "https://github.com/bayshores/und"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.1.0/und-aarch64-apple-darwin"
      sha256 "5a969a408e125189e3ef3f838c8b291f3af542d3f785168ef80c38aff20309aa"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.1.0/und-x86_64-apple-darwin"
      sha256 "58fc255e36fb132168629cdfc77947a8cbce2b757ed9078768fd67cf540cef25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.1.0/und-aarch64-unknown-linux-gnu"
      sha256 "5a74c0f84359e67d08aca9ff64ccd17378f0342b166859692909f30b98d239b7"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.1.0/und-x86_64-unknown-linux-gnu"
      sha256 "beeea8f36c240f700bcc89500b60d2f8c89f797696ac98f2d522613b57f95130"
    end
  end

  def install
    bin.install Dir["und-*"].first => "und"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/und --version")
  end
end
