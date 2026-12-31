# Arterial blood pressure of one measurement.

std_msgs/Header header    # time of the measurement
float32 systolic          # highest pressure of the heartbeat [mmHg]
float32 diastolic         # lowest pressure of the heartbeat [mmHg]
float32 mean              # mean pressure [mmHg], NaN if unknown
float32 quality           # 0 (unusable) to 1 (good), NaN if unknown
