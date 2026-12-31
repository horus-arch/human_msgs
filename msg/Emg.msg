# Electromyography (EMG): consecutive samples of one channel.
#
# The voltage is raw or filtered, see EmgInfo. Activation relative to a reference contraction is a
# MuscleActivation.

std_msgs/Header header   # time of the first sample
string name              # channel name, unique among the channels of the device, e.g. "right_soleus"
Muscle muscle            # muscle the signal comes from
float32 sample_rate      # [Hz], sample i was taken at header.stamp + i / sample_rate
float32[] voltage        # [V]
float32 quality          # 0 (unusable) to 1 (good), NaN if unknown
