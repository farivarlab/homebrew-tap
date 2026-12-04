# Farivar Lab Homebrew tap

Homebrew formulae for Farivar Lab tools.

## Erebix

Erebix (formerly Raw MRI Data Explorer) is a desktop viewer for Siemens MRI
Twix raw data (`.dat`). Source and releases:
[farivarlab/RAWDATA_Viewer](https://github.com/farivarlab/RAWDATA_Viewer).

```sh
brew install farivarlab/tap/erebix
erebix path/to/meas.dat
```

Upgrade with `brew upgrade erebix`; remove with `brew uninstall erebix`.
An existing `raw-mri-data-explorer` install moves to `erebix` on the next
`brew upgrade` (`formula_renames.json` maps the old name).

The formula installs the release's Python source distribution into a private
virtualenv, taking PySide6, NumPy, pandas and h5py from their PyPI wheels.

## Maintaining

Publishing a RAWDATA_Viewer release updates `Formula/erebix.rb` (and
`formula_renames.json`) automatically: its
[Update package managers](https://github.com/farivarlab/RAWDATA_Viewer/actions/workflows/update-packages.yml)
workflow pushes the release's rendered file here, and the **Test formula** workflow
then installs every formula in `Formula/` to check it. To update by hand, replace
the file with the one attached to the release and push.
