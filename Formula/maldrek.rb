class Maldrek < Formula
  desc "Multi-harness specialist orchestration, quality bar, and review sweeps"
  homepage "https://github.com/mitchell-abbott/maldrek"
  version "3.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mitchell-abbott/maldrek/releases/download/v3.0.1/maldrek_3.0.1_darwin_arm64.tar.gz"
      sha256 "c6aa1bfad36db98569db477f7a204555db2552b151d6b050398e168711fa8c46"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/maldrek/releases/download/v3.0.1/maldrek_3.0.1_darwin_amd64.tar.gz"
      sha256 "538d118dc3c91a4e840dca5cebff3e91a9652d044d2c6eca508a95f0c65b7927"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mitchell-abbott/maldrek/releases/download/v3.0.1/maldrek_3.0.1_linux_arm64.tar.gz"
      sha256 "e1adff98207fe61ed96533b305cd7d922b60ca46d699c4c778dbb577210dd83b"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/maldrek/releases/download/v3.0.1/maldrek_3.0.1_linux_amd64.tar.gz"
      sha256 "b6196b5ee99f1603509d226e398f393fe3805097b1462a1158667042b11c4f55"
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
