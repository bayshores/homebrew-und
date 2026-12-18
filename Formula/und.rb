# Written by scripts/homebrew-formula.sh in github.com/bayshores/und.
# Each release of und replaces this file: do not change it by hand.
class Und < Formula
  desc "Exact map of your codebase, read from the code with tree-sitter"
  homepage "https://github.com/bayshores/und"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.3.1/und-cli-mac-apple-silicon"
      sha256 "da2c0f14a25c230849446afef21367e0023338a4c0da5a99ff6cac8518947f76"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.3.1/und-cli-mac-intel"
      sha256 "6258bda7b83fda1d18571aeeac359278a1acbef254a430e15af571510536176b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.3.1/und-cli-linux-arm64"
      sha256 "e27967dd07c79e4b502c335bd020469a924a187e9c3acebc261b7868f0eef1b4"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.3.1/und-cli-linux-x64"
      sha256 "055e751705374ec20809976c99f4e4d071c4206256d59bad5fcc1fcd2cd93825"
    end
  end

  def install
    bin.install Dir["und-cli-*"].first => "und"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/und --version")
  end
end
