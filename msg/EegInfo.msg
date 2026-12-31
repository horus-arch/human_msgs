# How an Eeg or EegArray topic was recorded.
#
# Published once on a latched topic next to the data, e.g. eeg_info for eeg. Text is empty and numbers are 0 if unknown.

uint8 PLACEMENT_UNKNOWN = 0
uint8 PLACEMENT_10_20 = 1          # international 10-20 system
uint8 PLACEMENT_10_10 = 2          # 10-10 system, more electrodes between those of the 10-20
uint8 PLACEMENT_10_5 = 3           # 10-5 system, more electrodes between those of the 10-10

uint8 ELECTRODE_UNKNOWN = 0
uint8 ELECTRODE_GEL = 1            # with conductive gel or paste
uint8 ELECTRODE_SALINE = 2         # wetted with salt water
uint8 ELECTRODE_DRY = 3            # directly on the skin

std_msgs/Header header
DeviceInfo device
SignalInfo signal
uint8 placement                    # PLACEMENT_*
uint8 electrode_type               # ELECTRODE_*
string reference                   # reference electrode, e.g. "A1", "linked_ears", "average"
string ground                      # ground electrode, e.g. "Fpz"
