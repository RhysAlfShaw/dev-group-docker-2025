import sys
from astropy.io import fits
import astropy

print(f"Astropy version: {astropy.__version__}")
with fits.open(sys.argv[1]) as hdul:
    print(hdul.info())
    print(f"Object: {hdul[0].header['OBJECT']}")
    print(f"Data shape: {hdul[0].data.shape}")
