# Activation of one muscle, relative to a reference contraction.

uint8 REFERENCE_UNKNOWN = 0
uint8 REFERENCE_MVC = 1          # maximum voluntary contraction
uint8 REFERENCE_TASK_PEAK = 2    # highest value during the task
uint8 REFERENCE_TASK_MEAN = 3    # mean value during the task

std_msgs/Header header
Muscle muscle
float32 activation               # 0 is rest, 1 is the reference, can be above 1
uint8 reference                  # REFERENCE_*
