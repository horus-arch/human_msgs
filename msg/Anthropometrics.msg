# Body measurements of one person.
#
# The heights are without shoes. A value of 0 is not measured.

std_msgs/Header header    # when the person was measured
float32 mass              # [kg]
float32 height            # floor to the top of the head [m]
float32 shoulder_height   # floor to the acromion [m]
float32 hip_height        # floor to the greater trochanter [m]
float32 knee_height       # floor to the lateral epicondyle of the femur [m]
float32 ankle_height      # floor to the lateral malleolus [m]
float32 shoulder_width    # left to right acromion [m]
float32 hip_width         # left to right anterior superior iliac spine [m]
float32 arm_span          # fingertip to fingertip, arms out to the sides [m]
float32 elbow_span        # elbow to elbow, arms out to the sides [m]
float32 wrist_span        # wrist to wrist, arms out to the sides [m]
float32 foot_length       # heel to the longest toe [m]
float32 foot_width        # widest part of the foot [m]
float32 sole_thickness    # height added by the shoes worn during the recording [m]
