class Trackprune < Formula
  include Language::Python::Virtualenv

  desc "Remove unwanted audio tracks from Matroska files without re-encoding"
  homepage "https://github.com/infogrind/trackprune"
  url "https://github.com/infogrind/trackprune/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "e13343974030b41d31d3e767aae84ae02c8ae0a7f7852b43a964efbfece00f8b"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "libyaml"
  depends_on "mkvtoolnix"
  depends_on "python@3.12"

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/76/b8/c0b780928e2fb1c87e9e375818c6f121da2398b071012d1747be300b83f4/pyyaml-6.0.4.tar.gz"
    sha256 "e24bf71af8a432d7808fabff134d38dfe16d3cbb41f2873bb4b1e42422de0a1a"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trackprune --version")
    (testpath/"film.mkv").write "not a film"
    output = shell_output("#{bin}/trackprune plan film.mkv -o plan.yaml", 1)
    assert_match "not a Matroska file", output
  end
end
