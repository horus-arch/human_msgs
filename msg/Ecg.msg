# Electrocardiography (ECG): consecutive samples of one lead.
#
# The constants are the standard 12 leads. A device with its own lead uses another name.

string LEAD_I = "I"
string LEAD_II = "II"
string LEAD_III = "III"
string LEAD_AVR = "aVR"
string LEAD_AVL = "aVL"
string LEAD_AVF = "aVF"
string LEAD_V1 = "V1"
string LEAD_V2 = "V2"
string LEAD_V3 = "V3"
string LEAD_V4 = "V4"
string LEAD_V5 = "V5"
string LEAD_V6 = "V6"

std_msgs/Header header   # time of the first sample
string name              # lead, LEAD_* or another name
float32 sample_rate      # [Hz], sample i was taken at header.stamp + i / sample_rate
float32[] voltage        # [V]
float32 quality          # 0 (unusable) to 1 (good), NaN if unknown
