# Electroencephalography (EEG): consecutive samples of one electrode.
#
# The voltage is measured against the reference in EegInfo.

std_msgs/Header header   # time of the first sample
string name              # electrode, in the placement system of EegInfo, e.g. "Cz"
float32 sample_rate      # [Hz], sample i was taken at header.stamp + i / sample_rate
float32[] voltage        # [V]
float32 quality          # 0 (unusable) to 1 (good), NaN if unknown
float32 impedance        # between the electrode and the skin [ohm], NaN if unknown
