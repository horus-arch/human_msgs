# Event in the gait cycle of one foot.

uint8 SIDE_UNKNOWN = 0
uint8 SIDE_LEFT = 1
uint8 SIDE_RIGHT = 2

uint8 EVENT_UNKNOWN = 0
uint8 EVENT_INITIAL_CONTACT = 1    # the foot touches the ground, also called heel strike
uint8 EVENT_FOOT_FLAT = 2          # the whole foot is on the ground
uint8 EVENT_HEEL_OFF = 3           # the heel leaves the ground
uint8 EVENT_TOE_OFF = 4            # the foot leaves the ground

std_msgs/Header header             # time of the event, not of its detection
uint8 side                         # SIDE_*
uint8 event                        # EVENT_*
float32 confidence                 # 0 to 1, NaN if unknown
