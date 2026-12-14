class Stewardkit < Formula
  desc "Multi-harness specialist orchestration, quality bar, and review sweeps"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.0.0/stewardkit_1.0.0_darwin_arm64.tar.gz"
      sha256 "fc865a6fdfa0e24bb8ac5146fc54921575187cb9b1b7ebe21ef1ff3dd37ceb52"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.0.0/stewardkit_1.0.0_darwin_amd64.tar.gz"
      sha256 "db3b429755b12db8d0f81a3cedfe1f8cd948373ed7170f3ed091bd1b41ef2ee2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.0.0/stewardkit_1.0.0_linux_arm64.tar.gz"
      sha256 "0ca64bedfe33a0bfc75aeaaafcedfb2ddc5c37ff8493fcd1227fcd326954da7f"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/stewardkit/releases/download/v1.0.0/stewardkit_1.0.0_linux_amd64.tar.gz"
      sha256 "60bf2b55f460cc725d12c31cba3886729a2265f35da30ff7962501af43efafbb"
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
