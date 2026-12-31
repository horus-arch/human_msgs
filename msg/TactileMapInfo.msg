# Cells of a TactileMap.
#
# Published once on a latched topic next to the data, e.g. left_info for left. The arrays have one value per cell, in
# the order of the lists in TactileMap. There can be any number of cells, on a grid or not.
#
# The frame of an insole starts at the back end of its heel, in the middle of its width: x points to the toes, y to the
# left and z up.

string LEFT_FOOT = "left_foot"
string RIGHT_FOOT = "right_foot"
string SEAT = "seat"
string BACKREST = "backrest"
string BED = "bed"
string FLOOR = "floor"

std_msgs/Header header            # frame of the surface
DeviceInfo device
SignalInfo signal                 # of one cell
string location                   # what the surface is for, one of the constants or another name
geometry_msgs/Point[] position    # center of the cell [m]
float32[] area                    # of the cell [m^2], empty if unknown. It makes a force out of a pressure
