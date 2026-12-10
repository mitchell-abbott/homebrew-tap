class Stewardkit < Formula
  include Language::Python::Virtualenv

  desc "Multi-harness orchestration, intent-first review sweep, and test-parity toolkit"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  url "https://files.pythonhosted.org/packages/ea/6b/c42df0c1c9725fcb007c784b18de9a9d9c49360ba7c9a2726b2e8ef13ae5/stewardkit-0.6.0.tar.gz"
  sha256 "4c2d517538e98e0c5eed5087b3c5cac8ad3f795c0ce537a82e6f7b2c4fae17e3"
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
