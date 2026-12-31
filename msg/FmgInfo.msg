# How an Fmg or FmgArray topic was recorded.
#
# Published once on a latched topic next to the data, e.g. fmg_info for fmg. Text is empty and numbers are 0 if unknown.

uint8 SENSOR_UNKNOWN = 0
uint8 SENSOR_FORCE_RESISTOR = 1    # its resistance changes with the force on it
uint8 SENSOR_TEXTILE = 2           # a fabric whose resistance changes when it is pressed or stretched

std_msgs/Header header
DeviceInfo device
SignalInfo signal
uint8 sensor_type                  # SENSOR_*
string placement                   # how the sensors were placed, free text, e.g. "elastic band around the shank"
