# One inertial sensor worn on the body: its orientation, and what its gyroscope, accelerometer and magnetometer
# measure. For a sensor that is not worn by a person use sensor_msgs/Imu.
#
# The values are those of one moment. A device that delivers several moments at once publishes one message for
# each. The frame of the header is the sensor's own: the vectors are in its axes, and the orientation is the one of
# that frame in a fixed frame whose z points up, as in sensor_msgs/Imu. Without a magnetometer the heading of that
# fixed frame is arbitrary. Where the sensor sits on the body is not in the message: it is a fixed transform to its
# frame, for example a link of the model of the body.

std_msgs/Header header                       # time of the measurement, and the frame of the sensor
string name                                  # sensor name, unique among the sensors of the device
Segment segment                              # body segment it is on
geometry_msgs/Quaternion orientation         # of the sensor in a fixed frame with z up, NaN if not given
geometry_msgs/Vector3 angular_velocity       # [rad/s], NaN if unknown
geometry_msgs/Vector3 linear_acceleration    # [m/s^2], with gravity: at rest it points up, NaN if unknown
geometry_msgs/Vector3 magnetic_field         # [T], NaN if the sensor has no magnetometer
