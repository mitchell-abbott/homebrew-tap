class Stewardkit < Formula
  include Language::Python::Virtualenv

  desc "Multi-harness orchestration, intent-first review sweep, and test-parity toolkit"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  url "https://files.pythonhosted.org/packages/42/d8/21c5916f249c59177aef572803e20ec5d36d794b8d27d1fb0c7b7252b121/stewardkit-0.7.0.tar.gz"
  sha256 "76dce7d86fde0d04849a43636acc26ffbfe1f18dffad17409cd82c2af206f733"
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
