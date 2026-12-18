class Stewardkit < Formula
  desc "Multi-harness specialist orchestration, quality bar, and review sweeps"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  version "1.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.2.1/stewardkit_1.2.1_darwin_arm64.tar.gz"
      sha256 "328830f845947ec7d990d0c9d8fb7fdd32e4451af30e4f951160875e97ca5964"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.2.1/stewardkit_1.2.1_darwin_amd64.tar.gz"
      sha256 "780063a3ccf2677d44c7b9fa3de0f9ea9be87609977f1ed2679d1e8336295da1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.2.1/stewardkit_1.2.1_linux_arm64.tar.gz"
      sha256 "25bd14a04117e86ef4471cafc9ef5180995060b50ed27b98cd4c02a07268c4b6"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.2.1/stewardkit_1.2.1_linux_amd64.tar.gz"
      sha256 "08a6a5c29169d06c2679345f5982337d4a8fd169cea76049357d04821d2f55bb"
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
