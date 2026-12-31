# Contributing

Open an issue before a new message, with the data it carries and who would use it.

## Rules for a message

1. If a standard ROS 2 message fits, use that one instead.
2. A message describes one thing. If several are measured together, add an `Array` version.
3. Put in the message what changes with every sample, and in the `Info` what stays the same.
4. Name the field after the quantity (`voltage`, `heart_rate`), and write its unit in the comment.
5. Follow the conventions of the [README](README.md): SI units, unknown values, names.
6. Say in the first lines when another message fits better, as `sensor_msgs` does.
7. Write each constant with the name of its field first (`SIDE_LEFT`), and 0 as `UNKNOWN`.
8. Do not name a product or a manufacturer, except to credit the source of a definition.

## Add or change a message

1. Add the file to `msg/` and to the list in `CMakeLists.txt`.
2. Add it to the tables of the README.
3. Check that it builds, and look at the result:

```bash
colcon build --packages-select human_msgs
source install/setup.bash
ros2 interface show human_msgs/msg/<Message>
```
