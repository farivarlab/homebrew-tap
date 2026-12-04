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

Each RAWDATA_Viewer release attaches a ready-made `raw-mri-data-explorer.rb`
with the new version and checksum. Replace `Formula/raw-mri-data-explorer.rb`
with it and push; the **Test formula** workflow installs and tests it on macOS.
