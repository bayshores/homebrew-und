# Written by scripts/homebrew-formula.sh in github.com/bayshores/und.
# Each release of und replaces this file: do not change it by hand.
class Und < Formula
  desc "Exact map of your codebase, read from the code with tree-sitter"
  homepage "https://github.com/bayshores/und"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.3.0/und-cli-mac-apple-silicon"
      sha256 "dd375a18f04f1996963902d52378a83ab8dbffa1fb55e97348e8e0a66aff5a93"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.3.0/und-cli-mac-intel"
      sha256 "4c5f267fbe66669149ec3b06230e509fc5f149657bc70949b9ea880b525a7103"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.3.0/und-cli-linux-arm64"
      sha256 "a121046c7e447a86ca46b7fcb624a6950d10421275931c7150d675839bcc58bb"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.3.0/und-cli-linux-x64"
      sha256 "bd9a4701dd46dbb8ac944f67888476d398d3da83f0a2adfb113f0b38d48fe8ad"
    end
  end

  def install
    bin.install Dir["und-cli-*"].first => "und"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/und --version")
  end
end
