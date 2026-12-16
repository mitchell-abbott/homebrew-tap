class Stewardkit < Formula
  desc "Multi-harness specialist orchestration, quality bar, and review sweeps"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.1.0/stewardkit_1.1.0_darwin_arm64.tar.gz"
      sha256 "743610af2925f54a161f0e0ceb2d9af6e453ecbc19c078719dc33af9cb58274c"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.1.0/stewardkit_1.1.0_darwin_amd64.tar.gz"
      sha256 "bfd3158b1613d35104832c44d2405eae42c86fa19adebdbddc0a09e29070cf0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.1.0/stewardkit_1.1.0_linux_arm64.tar.gz"
      sha256 "4136b132753a061cde644d79623e61079ea1fb9f97974f769d17f9f88e12219e"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.1.0/stewardkit_1.1.0_linux_amd64.tar.gz"
      sha256 "1468479124079b8b4d2a9ed72e7790b7792b153c36d83b55fa6af74afa96005f"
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
