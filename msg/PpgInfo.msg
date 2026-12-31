# How a Ppg or PpgArray topic was recorded.
#
# Published once on a latched topic next to the data, e.g. ppg_info for ppg. Text is empty and numbers are 0 if unknown.

uint8 MODE_UNKNOWN = 0
uint8 MODE_REFLECTION = 1          # light and detector on the same side, e.g. on the wrist
uint8 MODE_TRANSMISSION = 2        # light goes through the tissue, e.g. a finger clip

std_msgs/Header header
DeviceInfo device
SignalInfo signal
uint8 mode                         # MODE_*
string location                    # place on the body, e.g. "left_wrist", "right_index_finger"
