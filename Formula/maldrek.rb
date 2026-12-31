class Maldrek < Formula
  desc "Multi-harness specialist orchestration, quality bar, and review sweeps"
  homepage "https://github.com/mitchell-abbott/maldrek"
  version "3.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mitchell-abbott/maldrek/releases/download/v3.0.0/maldrek_3.0.0_darwin_arm64.tar.gz"
      sha256 "8f57e7c310e0722c699a15ba7349de186a560fbd34d1c4ee0deee06f822158cc"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/maldrek/releases/download/v3.0.0/maldrek_3.0.0_darwin_amd64.tar.gz"
      sha256 "65f89fec7c4aa5895c4c884cd3d344daefc631464d03123a580595d7c0cbc46e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mitchell-abbott/maldrek/releases/download/v3.0.0/maldrek_3.0.0_linux_arm64.tar.gz"
      sha256 "a57548f4c34b712e0d5412dc43865829ec6fc07258b6cb8a65f72651e7ce080d"
    end
    on_intel do
      url "https://github.com/mitchell-abbott/maldrek/releases/download/v3.0.0/maldrek_3.0.0_linux_amd64.tar.gz"
      sha256 "59b20a68c1950dfe78d15d141137588e20393e7509c2b1d20374dad919fe81ba"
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
