# MEO Open Specification: Device action

Part of the common device model: every hub integration maps its devices to it.

An action is something the device does when invoked; it holds no value to read.
If it leaves a value to read back, it is a [property](specs__dev_prop.md) instead.

Each entry in `acts` is an [action type](#action-type) number, e.g. `"acts": [0]`. An action is
identified by its index in `acts`. It takes an optional signed 16-bit argument.

## Action type

| Value | Type       | Argument | Does                                                  |
|-------|------------|----------|-------------------------------------------------------|
| `0`   | `identify` | none     | Makes the device noticeable once, e.g. a blink or beep |
| `1`   | `reboot`   | none     | Replies, then restarts the device                      |
