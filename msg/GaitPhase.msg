# Phase of one leg in the gait cycle.
#
# The cycle starts at the initial contact of the foot and ends at its next initial contact.

uint8 SIDE_UNKNOWN = 0
uint8 SIDE_LEFT = 1
uint8 SIDE_RIGHT = 2

uint8 PHASE_UNKNOWN = 0
uint8 PHASE_STANCE = 1                 # the foot is on the ground
uint8 PHASE_SWING = 2                  # the foot is in the air

uint8 SUBPHASE_UNKNOWN = 0
uint8 SUBPHASE_LOADING_RESPONSE = 1    # stance, until the other foot leaves the ground
uint8 SUBPHASE_MID_STANCE = 2          # stance, until the heel leaves the ground
uint8 SUBPHASE_TERMINAL_STANCE = 3     # stance, until the other foot touches the ground
uint8 SUBPHASE_PRE_SWING = 4           # stance, until the foot leaves the ground
uint8 SUBPHASE_INITIAL_SWING = 5       # swing, until the foot is next to the other one
uint8 SUBPHASE_MID_SWING = 6           # swing, until the lower leg is vertical
uint8 SUBPHASE_TERMINAL_SWING = 7      # swing, until the next initial contact

std_msgs/Header header
uint8 side                             # SIDE_*
uint8 phase                            # PHASE_*
uint8 subphase                         # SUBPHASE_*
float32 progress                       # 0 to 1 over the cycle, NaN if unknown
float32 confidence                     # 0 to 1, NaN if unknown
