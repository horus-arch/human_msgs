# Electrooculography (EOG): consecutive samples of one channel.
#
# The voltage is positive when the eyes turn right (horizontal) or up (vertical).

string HORIZONTAL = "horizontal"
string VERTICAL = "vertical"
string LEFT_VERTICAL = "left_vertical"      # left eye only
string RIGHT_VERTICAL = "right_vertical"    # right eye only

std_msgs/Header header   # time of the first sample
string name              # channel, one of the constants or another name
float32 sample_rate      # [Hz], sample i was taken at header.stamp + i / sample_rate
float32[] voltage        # [V]
float32 quality          # 0 (unusable) to 1 (good), NaN if unknown
