# Photoplethysmography (PPG): consecutive samples of one wavelength.
#
# The intensity has no physical unit: it is the share of the range of the light detector.

std_msgs/Header header   # time of the first sample
string name              # channel name, e.g. "green", "red", "infrared"
float32 wavelength       # of the light [nm], e.g. 525
float32 sample_rate      # [Hz], sample i was taken at header.stamp + i / sample_rate
float32[] intensity      # 0 to 1
float32 quality          # 0 (unusable) to 1 (good), NaN if unknown
