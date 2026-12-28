class Subocr < Formula
  include Language::Python::Virtualenv

  desc "Convert the image-based (PGS) subtitles of a movie to SRT with OCR"
  homepage "https://github.com/infogrind/subocr"
  url "https://github.com/infogrind/subocr/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "423a45edc63aa3da6dda5afd5bb76600e743523139c0eca3158354da8f27b546"
  license "MIT"

  depends_on "ffmpeg"
  depends_on :macos
  depends_on "python@3.13"

  resource "pyobjc-core" do
    url "https://files.pythonhosted.org/packages/36/5f/b14b6b66a38f628af7a0983728f8d7360f17b68075bcd86631872aa7bb71/pyobjc_core-13.1.tar.gz"
    sha256 "fd73c9020389c325d2045992134a8d89f8f554b46084c8ff36fe05a54bc9996e"
  end

  resource "pyobjc-framework-cocoa" do
    url "https://files.pythonhosted.org/packages/8d/f9/20f550e334092a7e762fc9a9e8214ea4750b622c08b594c20782910daa31/pyobjc_framework_cocoa-13.1.tar.gz"
    sha256 "2f373dedbfffc236ed2f6278b45ea5f053940e621a486b2e9f4d23a06b06ba22"
  end

  resource "pyobjc-framework-coreml" do
    url "https://files.pythonhosted.org/packages/95/fc/3a7365026b4551d322aa23ad8905445f92ea1bc0282ca8eae46a27d2a2e9/pyobjc_framework_coreml-13.1.tar.gz"
    sha256 "b6112f771495eafc7dbbe1fd17fe5e89aa315be09c2eece22ea4a68e1bc244de"
  end

  resource "pyobjc-framework-quartz" do
    url "https://files.pythonhosted.org/packages/76/07/8593e98a622f08b80b0d7622d1598be25ccdb506fce1bb38f5d46a2e6aec/pyobjc_framework_quartz-13.1.tar.gz"
    sha256 "08ac31f4193e8f433cadc53d4e3681cc39021c5846de75424a317e51d20885b1"
  end

  resource "pyobjc-framework-vision" do
    url "https://files.pythonhosted.org/packages/b1/a3/48fcee23de19fd05b1ae3c2e2654ec509ce8bb3641d773c7fef28697819d/pyobjc_framework_vision-13.1.tar.gz"
    sha256 "e3a6697324f004f57c32c6449e360e1d15daa98dbca45f85f2e07f9c17fef593"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    # Loads the Vision bindings, then fails on the missing file.
    output = shell_output("#{bin}/subocr missing.mkv 2>&1", 1)
    assert_match "input file not found", output
  end
end
