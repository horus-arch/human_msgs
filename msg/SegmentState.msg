# Pose and motion of one body segment.
#
# The origin of a segment is the joint that connects it to the segment before it, going out from the pelvis:
# the hip for the upper leg. The origin of the pelvis is the middle point between the hips.

std_msgs/Header header       # frame of the pose, the twist and the accel
Segment segment
geometry_msgs/Pose pose      # of the origin [m]
geometry_msgs/Twist twist    # of the origin [m/s, rad/s], NaN if unknown
geometry_msgs/Accel accel    # of the origin, without gravity [m/s^2, rad/s^2], NaN if unknown
