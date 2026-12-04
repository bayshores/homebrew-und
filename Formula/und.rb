# Written by scripts/homebrew-formula.sh in github.com/bayshores/und.
# Each release of und replaces this file: do not change it by hand.
class Und < Formula
  desc "Exact map of your codebase, read from the code with tree-sitter"
  homepage "https://github.com/bayshores/und"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.2.2/und-cli-mac-apple-silicon"
      sha256 "4136ba4905b3454d310e066a80f40dce5f48fdf05076f4fb93c102158d0ff624"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.2.2/und-cli-mac-intel"
      sha256 "ba2e144006de586b187dc8d3d258eeaf1b9e41719661deebb4977c261014cfe4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.2.2/und-cli-linux-arm64"
      sha256 "8eec650a4a2dc722f66173533100bac656ddbb3869f0c4d6668fac7d46e41153"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.2.2/und-cli-linux-x64"
      sha256 "326225ae266ed8b79e12d9e51bd021499997b2e9ac3b19fc16a5fcf798f3f492"
    end
  end

  def install
    bin.install Dir["und-cli-*"].first => "und"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/und --version")
  end
end
