# This is the filter file for the python golden-point model.
# The point of this is to create a software sims that behaves similarly to hardware
# This differs from MNE in that here I am choosing the number of taps

import mne
import numpy as np
from scipy import signal
import matplotlib.pyplot as plt
from mne.datasets import eegbci

