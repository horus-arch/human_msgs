# Contact of one foot with the ground, as an insole or a force plate gives it.
#
# The force of every cell of an insole is a TactileMap.
#
# The frame of an insole starts at the back end of its heel, in the middle of its width: x points to the toes, y to the
# left and z up. A force plate has a frame of its own.

uint8 SIDE_UNKNOWN = 0
uint8 SIDE_LEFT = 1
uint8 SIDE_RIGHT = 2

std_msgs/Header header                    # time of the measurement, frame of the center of pressure
uint8 side                                # SIDE_*
bool contact                              # true if any part of the foot touches the ground
bool regions_known                        # false if the sensor cannot tell the parts of the foot apart: the next
                                          # three then say nothing
bool heel_contact
bool midfoot_contact
bool forefoot_contact                     # includes the toes
float32 normal_force                      # [N], NaN if unknown
float32 force_coverage                    # share of the sole that normal_force is measured on, 0 to 1, e.g. 0.15 for 15 %;
                                          # 0 if unknown
geometry_msgs/Point center_of_pressure    # in the frame of the header [m], NaN if unknown or without contact
