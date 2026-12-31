# Electrodermal activity (EDA): consecutive samples of one place on the skin.
#
# The conductance is the sum of the slow level (SCL) and the fast responses (SCR). It is measured with an
# external voltage or current (exosomatic method).

std_msgs/Header header   # time of the first sample
string name              # place on the skin, e.g. "left_index_finger"
float32 sample_rate      # [Hz], sample i was taken at header.stamp + i / sample_rate
float32[] conductance    # [S]
float32 quality          # 0 (unusable) to 1 (good), NaN if unknown
