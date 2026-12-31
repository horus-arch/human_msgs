# A segment of the body.
#
# The constants, without the trunk, are the 23 segments commonly used in motion capture. Another segment uses its own
# name, in the same style.

string PELVIS = "pelvis"
string TRUNK = "trunk"    # all above the pelvis, if its parts are not measured
string L5 = "l5"
string L3 = "l3"
string T12 = "t12"
string T8 = "t8"
string NECK = "neck"
string HEAD = "head"

string RIGHT_SHOULDER = "right_shoulder"
string RIGHT_UPPER_ARM = "right_upper_arm"
string RIGHT_FOREARM = "right_forearm"
string RIGHT_HAND = "right_hand"
string RIGHT_UPPER_LEG = "right_upper_leg"
string RIGHT_LOWER_LEG = "right_lower_leg"
string RIGHT_FOOT = "right_foot"
string RIGHT_TOE = "right_toe"

string LEFT_SHOULDER = "left_shoulder"
string LEFT_UPPER_ARM = "left_upper_arm"
string LEFT_FOREARM = "left_forearm"
string LEFT_HAND = "left_hand"
string LEFT_UPPER_LEG = "left_upper_leg"
string LEFT_LOWER_LEG = "left_lower_leg"
string LEFT_FOOT = "left_foot"
string LEFT_TOE = "left_toe"

string name    # one of the constants or another name, empty if unknown
