# How an Eda or EdaArray topic was recorded.
#
# Published once on a latched topic next to the data, e.g. eda_info for eda. Text is empty and numbers are 0 if unknown.

uint8 EXCITATION_UNKNOWN = 0
uint8 EXCITATION_DC = 1            # constant voltage or current
uint8 EXCITATION_AC = 2            # alternating voltage or current

std_msgs/Header header
DeviceInfo device
SignalInfo signal
uint8 excitation                   # EXCITATION_*
float32 excitation_frequency       # [Hz], of EXCITATION_AC
