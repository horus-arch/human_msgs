# How a computed topic was made, e.g. a HeartRate or a GaitPhase.
#
# Published once on a latched topic, next to the data.

std_msgs/Header header
string method              # name of the algorithm, e.g. "pan_tompkins"
string software_version
string[] inputs            # topics it is computed from, empty if the device computes it
float32 window             # length of the data used for each value [s], 0 if unknown
float32 delay              # from the input to the result [s], 0 if unknown
DeviceInfo device          # the device that computes it, empty if a computer does
