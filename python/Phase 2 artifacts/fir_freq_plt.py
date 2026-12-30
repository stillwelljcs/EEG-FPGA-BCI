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

w, h = signal.freqz(taps_coeffs, a=1, fs=SAMPLE_FREQ, worN=512)

plt.plot(w, 20 * np.log10(np.abs(h)))
plt.xlabel("Frequency (Hz)")
plt.ylabel("Gain (dB)")
plt.title("Frequency response")
plt.show()