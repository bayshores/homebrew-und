# Written by scripts/homebrew-formula.sh in github.com/bayshores/und.
# Each release of und replaces this file: do not change it by hand.
class Und < Formula
  desc "Exact map of your codebase, read from the code with tree-sitter"
  homepage "https://github.com/bayshores/und"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.2.4/und-cli-mac-apple-silicon"
      sha256 "5dd1e8fe2b0c1fef5f489fe9462f697ca416e65fddad14a439a210167ee4651d"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.2.4/und-cli-mac-intel"
      sha256 "9c3f30270fb475d921608f1b8c8d6bce4f83ed5d736609ba396785306d1ecb04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.2.4/und-cli-linux-arm64"
      sha256 "55d211948d4fb7b2cb0db575688e51e5c479744071efcdca8f086fbb9ab07780"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.2.4/und-cli-linux-x64"
      sha256 "2ec86a830564fda31527b8a0256939dc8b48f7461d5b32852a78e90d9f219b61"
    end
  end

  def install
    bin.install Dir["und-cli-*"].first => "und"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/und --version")
  end
end
