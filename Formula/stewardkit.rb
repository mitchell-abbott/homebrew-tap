class Stewardkit < Formula
  include Language::Python::Virtualenv

  desc "Multi-harness orchestration, intent-first review sweep, and test-parity toolkit"
  homepage "https://github.com/mitchell-abbott/stewardkit"
  url "https://files.pythonhosted.org/packages/47/8f/ae48bd6ebd78f3fa3ea48b8c2aeb844207689fdcbb31fbba98b1ebddb8b2/stewardkit-0.4.0.tar.gz"
  sha256 "a40058fa41169c751c5afeef251d64dfd8375c851ef2ad3e640ad6c750c07480"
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
