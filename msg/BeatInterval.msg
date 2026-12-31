# Time between two heartbeats, also called RR interval. Heart rate variability is computed from it.

std_msgs/Header header    # time of the second beat
float32 interval          # [s]
float32 quality           # 0 (unusable) to 1 (good), NaN if unknown
