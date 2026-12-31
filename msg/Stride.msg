# One stride: from the initial contact of one foot to the next initial contact of the same foot.
#
# A value is NaN if unknown.

uint8 SIDE_UNKNOWN = 0
uint8 SIDE_LEFT = 1
uint8 SIDE_RIGHT = 2

std_msgs/Header header            # end of the stride
uint8 side                        # SIDE_*
float32 duration                  # [s]
float32 length                    # along the walking direction [m]
float32 speed                     # [m/s]
float32 stance_duration           # this foot on the ground [s]
float32 swing_duration            # this foot in the air [s]
float32 single_support_duration   # only this foot on the ground [s]
float32 double_support_duration   # both feet on the ground [s]
