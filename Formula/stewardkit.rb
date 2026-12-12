class Stewardkit < Formula
  include Language::Python::Virtualenv

  desc "Multi-harness orchestration, intent-first review sweep, and test-parity toolkit"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  url "https://files.pythonhosted.org/packages/62/d1/a011a5328c51c5c303604b1cb1642f73bc41742f5172c7caec028c0f2ccf/stewardkit-0.8.0.tar.gz"
  sha256 "7288079d5fb02102bec06c00cabf65328fa501239daeab7b010c4bb800b9b07a"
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
