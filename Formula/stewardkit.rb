class Stewardkit < Formula
  include Language::Python::Virtualenv

  desc "Multi-harness orchestration, intent-first review sweep, and test-parity toolkit"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  url "https://files.pythonhosted.org/packages/48/fd/9760bc594eb697b0c338775fa468a80cfae732bb509932194dc5293458e7/stewardkit-0.5.0.tar.gz"
  sha256 "dd818bd32afddbf5149eb11f388f6dcf9735178c17c880e0ef07ac8d09e8cff8"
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
