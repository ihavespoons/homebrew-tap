class Bead < Formula
  desc "Search local Claude Code and Oh My Pi sessions over MCP"
  homepage "https://github.com/diffsec/bead"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/diffsec/bead/releases/download/v0.3.1/bead_0.3.1_darwin_arm64.tar.gz"
      sha256 "f9ee6804f3d7e657839c88a42fac628251ffadcc08f7506a2be05263f578bcac"
    end
    on_intel do
      url "https://github.com/diffsec/bead/releases/download/v0.3.1/bead_0.3.1_darwin_amd64.tar.gz"
      sha256 "c6ebc03b273535e873b8066b579d2ebfceeba54cd7389bfc5ebc9f028898b9b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/diffsec/bead/releases/download/v0.3.1/bead_0.3.1_linux_arm64.tar.gz"
      sha256 "c2f96df61d7135b33a462d813ff4270d659ad9e881c1ecd0c8bf2cfe8e95895f"
    end
    on_intel do
      url "https://github.com/diffsec/bead/releases/download/v0.3.1/bead_0.3.1_linux_amd64.tar.gz"
      sha256 "6603ade497d48efdc66a75da9b20c1cfdc710c99451c133ec2e2d0e2ccda9fc0"
    end
  end

  def install
    bin.install "bead"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/bead --version").strip
  end
end
