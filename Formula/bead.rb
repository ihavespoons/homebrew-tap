class Bead < Formula
  desc "Search local Claude Code and Oh My Pi sessions over MCP"
  homepage "https://github.com/diffsec/bead"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/diffsec/bead/releases/download/v0.3.0/bead_0.3.0_darwin_arm64.tar.gz"
      sha256 "9a807c5c64a9e127484805052e89d33995afba4058845fbab1950bb248536049"
    end
    on_intel do
      url "https://github.com/diffsec/bead/releases/download/v0.3.0/bead_0.3.0_darwin_amd64.tar.gz"
      sha256 "7a19aac3a67fb8af3d7912ce7eec004e8dcfcf2563d62744fa54b3d4b9dc2198"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/diffsec/bead/releases/download/v0.3.0/bead_0.3.0_linux_arm64.tar.gz"
      sha256 "baf26126faac17fe2630b94e1e3fa65b65aed6b1a67988038a0bbef7a3970165"
    end
    on_intel do
      url "https://github.com/diffsec/bead/releases/download/v0.3.0/bead_0.3.0_linux_amd64.tar.gz"
      sha256 "c651aa9608ee15e5711d504ff348340ab6725c4493f288eb048c837253f81a60"
    end
  end

  def install
    bin.install "bead"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/bead --version").strip
  end
end
