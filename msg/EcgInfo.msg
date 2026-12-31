# How an Ecg or EcgArray topic was recorded.
#
# Published once on a latched topic next to the data, e.g. ecg_info for ecg. Text is empty and numbers are 0 if unknown.

uint8 PLACEMENT_UNKNOWN = 0
uint8 PLACEMENT_LIMBS = 1          # limb electrodes on the wrists and ankles
uint8 PLACEMENT_TORSO = 2          # limb electrodes moved to the torso, for recordings in motion
uint8 PLACEMENT_CHEST_STRAP = 3    # two electrodes in a strap

std_msgs/Header header
DeviceInfo device
SignalInfo signal
uint8 placement                    # PLACEMENT_*
