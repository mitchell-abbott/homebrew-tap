class Stewardkit < Formula
  include Language::Python::Virtualenv

  desc "Multi-harness orchestration, intent-first review sweep, and test-parity toolkit"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  url "https://files.pythonhosted.org/packages/d3/a8/d5a089be52983c84f55e3cede72e44ab9a2dd17be161c98b30ff372b7101/stewardkit-0.9.0.tar.gz"
  sha256 "dbfbca3493c4e76f996fd22bdcd760a89ed2c7895f7ce78cb61fb883f353e39a"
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
