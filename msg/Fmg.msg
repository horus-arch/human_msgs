# Force myography (FMG): consecutive samples of one channel. A sensor over a muscle is pressed when the muscle
# contracts and gets thicker.
#
# Activation relative to a reference contraction is a MuscleActivation.

std_msgs/Header header   # time of the first sample
string name              # channel name, unique among the channels of the device, e.g. "right_soleus"
Muscle muscle            # muscle under the sensor
float32 sample_rate      # [Hz], sample i was taken at header.stamp + i / sample_rate
float32[] pressure       # of the muscle on the sensor [Pa]. The share of the range of the sensor, 0 to 1, if
                         # signal.calibrated of FmgInfo is false
float32 quality          # 0 (unusable) to 1 (good), NaN if unknown
