cmake_minimum_required(VERSION 3.8)

project(human_msgs)

find_package(ament_cmake REQUIRED)
find_package(builtin_interfaces REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(std_msgs REQUIRED)

set(msg_files
  # Signals
  "msg/Ecg.msg"
  "msg/EcgArray.msg"
  "msg/EcgInfo.msg"
  "msg/Eda.msg"
  "msg/EdaArray.msg"
  "msg/EdaInfo.msg"
  "msg/Eeg.msg"
  "msg/EegArray.msg"
  "msg/EegInfo.msg"
  "msg/Emg.msg"
  "msg/EmgArray.msg"
  "msg/EmgInfo.msg"
  "msg/Eog.msg"
  "msg/EogArray.msg"
  "msg/EogInfo.msg"
  "msg/Fmg.msg"
  "msg/FmgArray.msg"
  "msg/FmgInfo.msg"
  "msg/Ppg.msg"
  "msg/PpgArray.msg"
  "msg/PpgInfo.msg"
  "msg/InertialSensor.msg"
  "msg/InertialSensorArray.msg"
  "msg/TactileMap.msg"
  "msg/TactileMapInfo.msg"

  # Stimulation
  "msg/Stimulation.msg"
  "msg/StimulationArray.msg"

  # Parts of other messages
  "msg/DeviceInfo.msg"
  "msg/Muscle.msg"
  "msg/Segment.msg"
  "msg/SignalInfo.msg"

  # Body state
  "msg/BeatInterval.msg"
  "msg/BloodPressure.msg"
  "msg/CenterOfMass.msg"
  "msg/EstimateInfo.msg"
  "msg/FootContact.msg"
  "msg/GaitEvent.msg"
  "msg/GaitPhase.msg"
  "msg/HeartRate.msg"
  "msg/MuscleActivation.msg"
  "msg/MuscleActivationArray.msg"
  "msg/OxygenSaturation.msg"
  "msg/RespiratoryRate.msg"
  "msg/SegmentState.msg"
  "msg/SegmentStateArray.msg"
  "msg/Step.msg"
  "msg/Stride.msg"

  # Person
  "msg/Anthropometrics.msg"
  "msg/SubjectiveRating.msg"
)
rosidl_generate_interfaces(${PROJECT_NAME}
  ${msg_files}
  DEPENDENCIES builtin_interfaces geometry_msgs std_msgs
)

ament_export_dependencies(rosidl_default_runtime)

ament_package()
