# How an Emg or EmgArray topic was recorded.
#
# Published once on a latched topic next to the data, e.g. emg_info for emg. Text is empty and numbers are 0 if unknown.

uint8 ELECTRODE_UNKNOWN = 0
uint8 ELECTRODE_SURFACE = 1        # on the skin
uint8 ELECTRODE_NEEDLE = 2         # in the muscle
uint8 ELECTRODE_FINE_WIRE = 3      # in the muscle

std_msgs/Header header
DeviceInfo device
SignalInfo signal
uint8 electrode_type               # ELECTRODE_*
float32 interelectrode_distance    # between the centers of the two electrodes of a channel [m]
string placement                   # how the electrodes were placed, free text
