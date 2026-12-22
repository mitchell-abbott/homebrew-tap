class Stewardkit < Formula
  desc "Multi-harness specialist orchestration, quality bar, and review sweeps"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.3.0/stewardkit_1.3.0_darwin_arm64.tar.gz"
      sha256 "6489fabad672de9f9baa37265e36e6687affa514d8272132e0e596c00f526bca"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.3.0/stewardkit_1.3.0_darwin_amd64.tar.gz"
      sha256 "6eb241cbf02e4c93cb22784bc943c80b0d9dd5882da2e3180d61c3f11c786f9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.3.0/stewardkit_1.3.0_linux_arm64.tar.gz"
      sha256 "6319932c1b357785cd6b15136eaaec5847d898981d1b977c673c2cada6c44aef"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.3.0/stewardkit_1.3.0_linux_amd64.tar.gz"
      sha256 "a3bb20e4c133a9f0412d38386339dbfabd6af827a3e0ac60f8d9b0d2e28f7410"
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
