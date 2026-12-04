# MEO Open Specification: Device action

An action is something the device does when invoked; it holds no value to read.

Each entry in `acts` is an [action type](#action-type) number, e.g. `"acts": [0]`. An action is
identified by its index in `acts`. It takes an optional signed 16-bit argument.

## Action type

| Value | Type       | Argument | Does                                                  |
|-------|------------|----------|-------------------------------------------------------|
| `0`   | `identify` | none     | Makes the device noticeable once, e.g. a blink or beep |
