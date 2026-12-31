# Heart rate.

std_msgs/Header header    # time of the measurement
float32 heart_rate        # [beats/min]
float32 quality           # 0 (unusable) to 1 (good), NaN if unknown
