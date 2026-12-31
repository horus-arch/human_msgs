# Range and filters of a signal. A value is 0 if unknown, or if the filter is not used. The range is unknown
# if min_range and max_range are equal.

bool calibrated             # true if the data is in the unit of its message; false if that unit is not known: the
                            # data is then the share of the range of the sensor, 0 to 1
float32 min_range           # smallest value that can be measured, in the unit of the data
float32 max_range           # largest value that can be measured, in the unit of the data
float32 resolution          # smallest difference that can be measured, in the unit of the data
float32 high_pass_cutoff    # [Hz]
float32 low_pass_cutoff     # [Hz]
float32 notch_frequency     # [Hz], usually 50 or 60, the frequency of the power line
