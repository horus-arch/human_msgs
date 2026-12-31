# Electrical stimulation given to one muscle (FES or NMES), through one channel of a stimulator.
#
# It says what the stimulator is doing, not what it is asked to do. The stimulator sends short pulses; more
# current or longer pulses make a stronger contraction. Without stimulation the current is 0.

std_msgs/Header header    # time from which these values apply
string name               # channel name, unique among the channels of the device, e.g. "right_soleus"
Muscle muscle             # muscle under the electrodes
float32 current           # amplitude of the pulses [A], e.g. 0.03
float32 pulse_width       # length of one pulse [s], e.g. 0.0003
float32 frequency         # pulses per second [Hz], e.g. 40
