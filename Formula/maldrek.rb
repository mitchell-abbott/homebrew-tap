class Maldrek < Formula
  desc "Multi-harness specialist orchestration, quality bar, and review sweeps"
  homepage "https://github.com/mitchell-abbott/maldrek"
  version "3.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mitchell-abbott/maldrek/releases/download/v3.0.2/maldrek_3.0.2_darwin_arm64.tar.gz"
      sha256 "54d299e9b5335d63865eb9e5db11a455d21d7aed6564fcf5d238a8007653837c"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/maldrek/releases/download/v3.0.2/maldrek_3.0.2_darwin_amd64.tar.gz"
      sha256 "765f5154d2fa31ddde24f68ebf93ce2383d7d1257e695189507bd70d8cf39f87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mitchell-abbott/maldrek/releases/download/v3.0.2/maldrek_3.0.2_linux_arm64.tar.gz"
      sha256 "a4f158ee6be6832f3d9263841fbbed3b0d0ef920bb7500d24a2b30906fd73737"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/maldrek/releases/download/v3.0.2/maldrek_3.0.2_linux_amd64.tar.gz"
      sha256 "5b6d58af63e83548bf1f8077065241e0da8c93c0b739188e4b413e90dd10f83c"
    end
  end

  def install
    bin.install "maldrek"
    bin.install_symlink "maldrek" => "stewardkit"
  end

  test do
    assert_equal "maldrek #{version}", shell_output("#{bin}/maldrek --version").strip
    assert_equal "maldrek #{version}", shell_output("#{bin}/stewardkit --version").strip
    home_dir = testpath/"home"
    home_dir.mkpath
    output = shell_output("#{bin}/maldrek config --home \"#{home_dir}\" --json")
    assert_match '"mode": "global"', output
    assert_match '"profile": "standard"', output
  end
end
