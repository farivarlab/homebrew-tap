class Erebix < Formula
  desc "Siemens Twix raw data viewer (formerly Raw MRI Data Explorer)"
  homepage "https://github.com/farivarlab/RAWDATA_Viewer"
  url "https://github.com/farivarlab/RAWDATA_Viewer/releases/download/v0.4.0/erebix-0.4.0.tar.gz"
  sha256 "7dc288200584ee00f67f13a9b43796645decf181180e757eeebf448208f53b0b"
  license "MIT"

  depends_on "python@3.12"

  def install
    python = Formula["python@3.12"].opt_bin/"python3.12"
    system python, "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "install", "--no-cache-dir", "--disable-pip-version-check", buildpath
    bin.install_symlink libexec/"bin/erebix"
  end

  def caveats
    <<~EOS
      Launch the viewer from a terminal:
        erebix [path/to/meas.dat]
    EOS
  end

  test do
    system libexec/"bin/python", "-c", "import siemens_explorer.twix, siemens_explorer.reconstruction"
    assert_match "Siemens", shell_output("#{bin}/erebix --help")
  end
end
