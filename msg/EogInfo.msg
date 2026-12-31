# How an Eog or EogArray topic was recorded.
#
# Published once on a latched topic next to the data, e.g. eog_info for eog. Text is empty and numbers are 0 if unknown.

uint8 MONTAGE_UNKNOWN = 0
uint8 MONTAGE_BIPOLAR = 1          # between two electrodes on opposite sides of the eyes
uint8 MONTAGE_REFERENTIAL = 2      # between each electrode and a common reference

std_msgs/Header header
DeviceInfo device
SignalInfo signal
uint8 montage                      # MONTAGE_*
string reference                   # reference electrode, e.g. "left_mastoid"; empty if bipolar
