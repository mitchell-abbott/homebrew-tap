class Stewardkit < Formula
  desc "Multi-harness specialist orchestration, quality bar, and review sweeps"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.2.0/stewardkit_1.2.0_darwin_arm64.tar.gz"
      sha256 "78b258eb240c1aa33e9582a4a44f3ab1c03c014c893582f9af250d11f98a7ee8"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.2.0/stewardkit_1.2.0_darwin_amd64.tar.gz"
      sha256 "2f962bb164fa135401a4efc73a87cde2095943648a5d915f76b12cc89fe05621"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.2.0/stewardkit_1.2.0_linux_arm64.tar.gz"
      sha256 "5897ecbd44247f8b3e164f595313dd6f292e1c1a6e94cac5bb48c754f1f8b798"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.2.0/stewardkit_1.2.0_linux_amd64.tar.gz"
      sha256 "6e99ec82c112754a04dddce2c9c0026337d531c5330c559ef552da891c4a2683"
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
