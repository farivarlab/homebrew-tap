# Farivar Lab Homebrew tap

Homebrew formulae for Farivar Lab tools.

## Raw MRI Data Explorer

A desktop viewer for Siemens MRI Twix raw data (`.dat`). Source and releases:
[farivarlab/RAWDATA_Viewer](https://github.com/farivarlab/RAWDATA_Viewer).

```sh
brew install farivarlab/tap/raw-mri-data-explorer
raw-mri-data-explorer path/to/meas.dat
```

Upgrade with `brew upgrade raw-mri-data-explorer`; remove with
`brew uninstall raw-mri-data-explorer`.

The formula installs the release's Python source distribution into a private
virtualenv, taking PySide6, NumPy, pandas and h5py from their PyPI wheels.

## Maintaining

Publishing a RAWDATA_Viewer release updates `Formula/raw-mri-data-explorer.rb` automatically: its
[Update package managers](https://github.com/farivarlab/RAWDATA_Viewer/actions/workflows/update-packages.yml)
workflow pushes the release's rendered file here, and the **Test formula** workflow
then installs the new version to check it. To update by hand, replace the file
with the one attached to the release and push.
