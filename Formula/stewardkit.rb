class Stewardkit < Formula
  include Language::Python::Virtualenv

  desc "Multi-harness orchestration, intent-first review sweep, and test-parity toolkit"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  url "https://files.pythonhosted.org/packages/31/b4/8c1d3e4e01f63b769fd739254628dc96575a66ed4cd2d1d0a8fb7fe8cbd2/stewardkit-0.1.0.tar.gz"
  sha256 "dc02ff7f40827f1e9a019fe4ef3eccf0c8f9bfa6d9c9157f005498483300acda"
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
