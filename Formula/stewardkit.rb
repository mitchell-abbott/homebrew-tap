class Stewardkit < Formula
  desc "Multi-harness specialist orchestration, quality bar, and review sweeps"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v2.0.0/stewardkit_2.0.0_darwin_arm64.tar.gz"
      sha256 "dabeadb1c76949183b875f7826009f34cba4c69889d35afa484b0b5f5af9e433"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v2.0.0/stewardkit_2.0.0_darwin_amd64.tar.gz"
      sha256 "fcbee8d29242ef9c2f560de06e009096deb891acbc514901406fbf40f1f2670b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v2.0.0/stewardkit_2.0.0_linux_arm64.tar.gz"
      sha256 "784246373eca2ec41864dfc5da68dad3545a78dab39759985fed17f5e8c56a2b"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v2.0.0/stewardkit_2.0.0_linux_amd64.tar.gz"
      sha256 "b66ca54e7446ecd359ba5fa571eea04c0b286f357c313a2841e785974d7f82b3"
    end
  end

  def install
    bin.install "stewardkit"
  end

  test do
    assert_equal "stewardkit #{version}", shell_output("#{bin}/stewardkit --version").strip
    home_dir = testpath/"home"
    home_dir.mkpath
    output = shell_output("#{bin}/stewardkit config --home \"#{home_dir}\" --json")
    assert_match '"mode": "global"', output
    assert_match '"profile": "standard"', output
  end
end
