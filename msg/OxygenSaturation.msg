# Oxygen saturation of the blood, measured through the skin (SpO2).

std_msgs/Header header       # time of the measurement
float32 oxygen_saturation    # 0 to 1
float32 quality              # 0 (unusable) to 1 (good), NaN if unknown
