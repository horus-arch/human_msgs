# Touch between the body and a surface with cells, e.g. an insole, a mat or a seat: the value of every cell.
#
# A sensor fills the list that it measures, force or pressure, and leaves the other empty. If signal.calibrated of
# TactileMapInfo is false, the list has the share of the range of the sensor, 0 to 1. The total force of an insole and
# its center of pressure are in FootContact. For the pressure of a gas or a liquid use sensor_msgs/FluidPressure.

std_msgs/Header header    # time of the measurement, frame of the surface
float32[] force           # on each cell [N], NaN if the cell is broken
float32[] pressure        # on each cell [Pa], NaN if the cell is broken
