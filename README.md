# human_msgs

human_msgs is a package with ROS 2 messages (.msg) for people: the signals measured on the body, and the state of the
body itself.

## List of Messages

### Biosignals

For each signal: the samples of one channel, an array of channels, and how they were recorded.

* [Emg](msg/Emg.msg), [EmgArray](msg/EmgArray.msg), [EmgInfo](msg/EmgInfo.msg): Electromyography, the muscles [V].
* [Fmg](msg/Fmg.msg), [FmgArray](msg/FmgArray.msg), [FmgInfo](msg/FmgInfo.msg): Force myography, the muscles [Pa].
* [Ecg](msg/Ecg.msg), [EcgArray](msg/EcgArray.msg), [EcgInfo](msg/EcgInfo.msg): Electrocardiography, the heart [V].
* [Eeg](msg/Eeg.msg), [EegArray](msg/EegArray.msg), [EegInfo](msg/EegInfo.msg): Electroencephalography, the brain [V].
* [Eog](msg/Eog.msg), [EogArray](msg/EogArray.msg), [EogInfo](msg/EogInfo.msg): Electrooculography, the eyes [V].
* [Eda](msg/Eda.msg), [EdaArray](msg/EdaArray.msg), [EdaInfo](msg/EdaInfo.msg): Electrodermal activity, the skin [S].
* [Ppg](msg/Ppg.msg), [PpgArray](msg/PpgArray.msg), [PpgInfo](msg/PpgInfo.msg): Photoplethysmography, the blood volume
  [0 to 1].

### Other sensors and stimulation

* [InertialSensor](msg/InertialSensor.msg): One inertial sensor worn on the body.
* [InertialSensorArray](msg/InertialSensorArray.msg): An array of inertial sensors.
* [TactileMap](msg/TactileMap.msg): Force or pressure on each cell of an insole, a mat or a seat.
* [TactileMapInfo](msg/TactileMapInfo.msg): Place and area of each cell of a TactileMap.
* [Stimulation](msg/Stimulation.msg): Electrical stimulation given to one muscle.
* [StimulationArray](msg/StimulationArray.msg): An array of stimulation channels.

### State of the body

* [SegmentState](msg/SegmentState.msg): Pose, velocity and acceleration of one body segment.
* [SegmentStateArray](msg/SegmentStateArray.msg): An array of body segments.
* [CenterOfMass](msg/CenterOfMass.msg): Position, velocity and acceleration of the center of mass of the body.
* [MuscleActivation](msg/MuscleActivation.msg): Activation of one muscle, relative to a reference contraction.
* [MuscleActivationArray](msg/MuscleActivationArray.msg): An array of muscle activations.
* [FootContact](msg/FootContact.msg): Contact, force and center of pressure of one foot.
* [GaitEvent](msg/GaitEvent.msg): One event of the gait cycle, such as an initial contact.
* [GaitPhase](msg/GaitPhase.msg): Where a leg is in the gait cycle.
* [Step](msg/Step.msg): Duration, length, width and clearance of one step.
* [Stride](msg/Stride.msg): Duration, length, speed and support times of one stride.
* [HeartRate](msg/HeartRate.msg): Heart rate.
* [BeatInterval](msg/BeatInterval.msg): Time between two heartbeats.
* [RespiratoryRate](msg/RespiratoryRate.msg): Respiratory rate.
* [OxygenSaturation](msg/OxygenSaturation.msg): Oxygen saturation of the blood.
* [BloodPressure](msg/BloodPressure.msg): Systolic, diastolic and mean blood pressure.
* [EstimateInfo](msg/EstimateInfo.msg): How any of these was computed: method, inputs and delay.

### The person

* [Anthropometrics](msg/Anthropometrics.msg): Body measurements.
* [SubjectiveRating](msg/SubjectiveRating.msg): A rating given by the person: exertion, pain, comfort or fatigue.

### Parts of other messages

* [DeviceInfo](msg/DeviceInfo.msg): Manufacturer, model, serial number, versions and calibration of a device.
* [SignalInfo](msg/SignalInfo.msg): Range, resolution and filters of a signal.
* [Muscle](msg/Muscle.msg): Side and name of a muscle.
* [Segment](msg/Segment.msg): Name of a body segment.

## Purpose

ROS has standard messages for robots and their sensors, but none for an electrocardiogram, a muscle activation, a body
segment or a gait phase. This package defines them in one shared place, so that drivers, algorithms and recordings from
different groups can be used together without depending on each other. It contains only messages, and depends only on
the standard ROS 2 ones.

## Conventions

* **Units** are SI. The exceptions are rates of the body (per minute), blood pressure (mmHg) and the wavelength of
  light (nm). Fractions go from 0 to 1, not to 100.
* **A value without a known unit** is the share of the range of the sensor, 0 to 1, with `calibrated` false in the
  `SignalInfo`. The numbers of the electronics, such as 255 or 1023, never leave a driver.
* **Unknown** is `NaN` for a measured value, because 0 is a real value; the publisher must set it. It is 0 in the
  `Info` messages, in `Anthropometrics` and where the message says so. A text or an array is empty, and a constant is
  `*_UNKNOWN`. A value that was lost or is too old is unknown too: it is never sent again with a new time.
* **Time** is the time of the measurement. For a signal it is the time of the first sample: sample `i` was taken at
  `header.stamp + i / sample_rate`.
* **Info messages** go on a latched topic (transient local) next to the data, e.g. `emg_info` for `emg`, and again when
  something changes. A driver may leave them out, and leaves empty what it does not know.

## Names

Names are lower case with underscores, and the side goes first: `right_`, `left_`. Segments are in
[Segment](msg/Segment.msg), muscles in [Muscle](msg/Muscle.msg) and the leads of an ECG in
[Ecg](msg/Ecg.msg). An electrode of an EEG has its name in the 10-20, 10-10 or 10-5 system, e.g. `Cz`.

Joints are for `sensor_msgs/JointState`, named `<side>_<joint>_<plane>`, e.g. `right_knee_sagittal`:

| Part | Values |
|---|---|
| side | `right`, `left`; none for the trunk |
| joint | `hip`, `knee`, `ankle`, `toe`, `clavicle`, `shoulder`, `elbow`, `wrist` |
| joint of the trunk | `lumbar`, `thoracic`, `neck`; or by level, named by its two vertebrae: `l5_s1`, `l4_l3`, `l1_t12`, `t9_t8`, `t1_c7`, `c1_head` |
| plane | `sagittal`, `frontal`, `transverse` |

Zero is standing upright. The positive direction is:

| Plane | Arms and legs, the same on both sides | Trunk |
|---|---|---|
| sagittal | flexion; at the ankle, toes up | bending forward |
| frontal | abduction, away from the middle of the body | bending to the right |
| transverse | internal rotation | turning to the left |

## Contributing

New messages and corrections are welcome: see [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)
