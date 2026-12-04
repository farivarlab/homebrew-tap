class RawMriDataExplorer < Formula
  desc "Native Qt desktop explorer for Siemens MRI Twix raw data"
  homepage "https://github.com/farivarlab/RAWDATA_Viewer"
  url "https://github.com/farivarlab/RAWDATA_Viewer/releases/download/v0.2.0/raw_mri_data_explorer-0.2.0.tar.gz"
  sha256 "843901d48d48be34ab832bbb0d2f2e5bfb70576c068887b01d168fabf006782b"
  license "MIT"

  depends_on "python@3.12"

  def install
    python = Formula["python@3.12"].opt_bin/"python3.12"
    system python, "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "install", "--no-cache-dir", "--disable-pip-version-check", buildpath
    bin.install_symlink libexec/"bin/raw-mri-data-explorer"
  end

  def caveats
    <<~EOS
      Launch the viewer from a terminal:
        raw-mri-data-explorer [path/to/meas.dat]
    EOS
  end

  test do
    system libexec/"bin/python", "-c", "import siemens_explorer.twix, siemens_explorer.reconstruction"
    assert_match "Siemens", shell_output("#{bin}/raw-mri-data-explorer --help")
  end
end
