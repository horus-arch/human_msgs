# Rating given by the person.

uint8 QUANTITY_UNKNOWN = 0
uint8 QUANTITY_EXERTION = 1
uint8 QUANTITY_PAIN = 2
uint8 QUANTITY_COMFORT = 3
uint8 QUANTITY_FATIGUE = 4

uint8 SCALE_UNKNOWN = 0
uint8 SCALE_BORG_6_20 = 1       # Borg rating of perceived exertion
uint8 SCALE_BORG_CR10 = 2       # Borg category-ratio scale, 0 to 10
uint8 SCALE_NUMERIC_0_10 = 3    # numeric rating scale
uint8 SCALE_VISUAL_0_100 = 4    # visual analogue scale
uint8 SCALE_LIKERT_1_5 = 5
uint8 SCALE_LIKERT_1_7 = 6

std_msgs/Header header          # time of the answer
uint8 quantity                  # QUANTITY_*
uint8 scale                     # SCALE_*
float32 rating
string location                 # place on the body, e.g. "right_knee" or a name of Segment; empty for the whole body
