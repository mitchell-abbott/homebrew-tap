class Stewardkit < Formula
  include Language::Python::Virtualenv

  desc "Multi-harness orchestration, intent-first review sweep, and test-parity toolkit"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  url "https://files.pythonhosted.org/packages/5f/3f/6fafbafaa83b9b673d4215ee3a930e9aaf4190ad064df65076e44651a1ab/stewardkit-0.2.0.tar.gz"
  sha256 "e0cda4bc37f6851050eef6507cfb15611fd83a4b4b31e8f3d3618a4695fd730d"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stewardkit --version")
    output = shell_output("#{bin}/stewardkit config --home #{testpath} --json")
    assert_match '"mode": "global"', output
  end
end
