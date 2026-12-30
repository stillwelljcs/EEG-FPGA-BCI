# This is the filter file for the python golden-point model.
# The point of this is to create a software sims that behaves similarly to hardware
# This differs from MNE in that here I am choosing the number of taps

import mne
import numpy as np
from scipy import signal
import matplotlib.pyplot as plt
from mne.datasets import eegbci

#constants
#filter
TAPS = 265
CUTOFF = [8,30]
WIDTH = 2
SAMPLE_FREQ = 160

#eeg
SUBJ = 1
RUN = 4

#load EEG data
files = eegbci.load_data(int(SUBJ), runs=RUN)
raw = mne.io.read_raw_edf(files[0], preload=True)
eegbci.standardize(raw)

#picking out c3 segment to test filter
c3_data = raw.get_data(picks='C3')[0]
segment10s = c3_data[:1600]

#causal filtering
taps_coeffs = signal.firwin(TAPS, CUTOFF, window='hamming', pass_zero=False, scale=True, fs=SAMPLE_FREQ)
eeg_filtered = signal.lfilter(taps_coeffs, 1, segment10s)

#MNE filter
eeg_mne = mne.filter.filter_data(
    segment10s, sfreq=SAMPLE_FREQ, l_freq=CUTOFF[0], h_freq=CUTOFF[1],
    method='fir', fir_window='hamming', fir_design='firwin',
    filter_length=TAPS, phase='zero', verbose=False
)
plt.plot(np.arange(len(segment10s))[:-132]/SAMPLE_FREQ, eeg_filtered[132:]*1e6, label="Causal (shifted 132)")
plt.plot(np.arange(len(segment10s))[:-132]/SAMPLE_FREQ, eeg_mne[:-132]*1e6, label="MNE (zero-phase)")
plt.xlabel("Time (s)")
plt.ylabel("Amplitude (uV)")
plt.title("Causal and MNE (zero-phase) filtered data overlayed")
plt.legend()
plt.show()

#psd
f, psd_before = signal.welch(segment10s, fs=SAMPLE_FREQ)
f, psd_after = signal.welch(eeg_filtered[264:], fs=SAMPLE_FREQ)

plt.figure()
plt.semilogy(f, psd_before, label="Raw")
plt.semilogy(f, psd_after, label="Filtered (causal)")
plt.xlabel("Frequency (Hz)")
plt.ylabel("Power (V²/Hz)")
plt.title("PSD before vs after FIR")
plt.legend()
plt.show()