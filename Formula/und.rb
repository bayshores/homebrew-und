# Written by scripts/homebrew-formula.sh in github.com/bayshores/und.
# Each release of und replaces this file: do not change it by hand.
class Und < Formula
  desc "Exact map of your codebase, read from the code with tree-sitter"
  homepage "https://github.com/bayshores/und"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.2.3/und-cli-mac-apple-silicon"
      sha256 "093e3c4239277bb0fc546d745723fb213ea174970ab05c640eceff48e7bb182c"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.2.3/und-cli-mac-intel"
      sha256 "e93dea7020a94d09b8d453105168b1b91f5269409c5a554ec3ff67f226086eb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bayshores/und/releases/download/v0.2.3/und-cli-linux-arm64"
      sha256 "99ed3bc5fb45e0959b10096bdd7028d26812113b8e121ba9d55b522fcf57889f"
    end
    on_intel do
      url "https://github.com/bayshores/und/releases/download/v0.2.3/und-cli-linux-x64"
      sha256 "6a36f26bf229cd76a4334f7fb1cc4f64f2f24aa53ad5f1472a706e0f572bb0ce"
    end
  end

  def install
    bin.install Dir["und-cli-*"].first => "und"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/und --version")
  end
end
