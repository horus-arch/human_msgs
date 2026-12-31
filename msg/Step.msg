# One step: from the initial contact of one foot to the next initial contact of the other foot.
#
# A value is NaN if unknown.

uint8 SIDE_UNKNOWN = 0
uint8 SIDE_LEFT = 1
uint8 SIDE_RIGHT = 2

std_msgs/Header header    # end of the step
uint8 side                # SIDE_*, the foot that ends the step
float32 duration          # [s]
float32 length            # between the heels, along the walking direction [m]
float32 width             # between the heels, across the walking direction [m]
float32 clearance         # highest point of the foot above the ground [m]
