class Stewardkit < Formula
  include Language::Python::Virtualenv

  desc "Multi-harness orchestration, intent-first review sweep, and test-parity toolkit"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  url "https://files.pythonhosted.org/packages/65/54/87f781370eee57436fa6d07cca23d9312752dec036faa555a2ad164be365/stewardkit-0.3.0.tar.gz"
  sha256 "a3bb25fd98f2084e0f3abbd72fc58fd35d4a7be51ce8936283eb429fdaad8ed4"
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
