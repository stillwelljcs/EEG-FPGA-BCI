import mne
import numpy as np
from scipy import signal
import matplotlib.pyplot as plt
from mne.datasets import eegbci

TAPS = 265
CUTOFF = [8,30]
WIDTH = 2
SAMPLE_FREQ = 160

taps_coeffs = signal.firwin(TAPS, CUTOFF, window='hamming', pass_zero=False, scale=True, fs=SAMPLE_FREQ)

print(taps_coeffs)

plt.stem(np.arange(TAPS)/160, taps_coeffs, linefmt=None, markerfmt=None, basefmt=None)
plt.xlabel("Time")
plt.ylabel("Coefficient")
plt.title("FIR taps")
plt.show()