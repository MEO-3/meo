# MEO Open Specification: Device property

Part of the common device model: every hub integration maps its devices to it.

A property is a value the device holds or, with notify-only access, something that happens on
the device.

Each entry in `props` is a pair of a [property type](#property-type) number and an
[access](#access) mask, e.g. `"props": [[1, 7], [20, 5]]`. A property is identified by its index
in `props`. Its value is a signed 16-bit integer.

## Access

| Bit | Access                       |
|-----|------------------------------|
| `1` | read                         |
| `2` | write                        |
| `4` | notify: the device pushes it |

Bits are added:

| Mask | Meaning                                                               |
|------|-----------------------------------------------------------------------|
| `1`  | read-only state                                                       |
| `3`  | read/write state                                                      |
| `5`  | read-only state, pushed on change                                     |
| `7`  | read/write state, pushed on change                                    |
| `4`  | event: holds no state; each push is something that happened           |

`2` and `6` are invalid: a write needs read; use an [action](specs__dev_act.md) instead. A device
declares at most the access its type allows, e.g. a read-only `switch` is `5`.

## Property type

Real value = `value` × scale. Range is the limit on the raw `value`. Access is the most the type
allows.

Each category owns a block of ten numbers (general `0`–`9`, light `10`–`19`, …); a new type takes
the next free number in its block.

| Value | Type            | Category    | Range            | Unit    | Scale | Access |
|-------|-----------------|-------------|------------------|---------|-------|--------|
| `0`   | `generic`       | general     | `(-32768-32767)` | none    | 1     | `7`    |
| `1`   | `switch`        | general     | `(0-1)`          | none    | 1     | `7`    |
| `2`   | `button`        | general     | `(1-3)`          | none    | 1     | `4`    |
| `10`  | `brightness`    | light       | `(0-100)`        | `%`     | 1     | `7`    |
| `11`  | `hue`           | light       | `(0-360)`        | `deg`   | 1     | `7`    |
| `12`  | `saturation`    | light       | `(0-100)`        | `%`     | 1     | `7`    |
| `13`  | `color_temp`    | light       | `(1000-10000)`   | `K`     | 1     | `7`    |
| `20`  | `temperature`   | climate     | `(-32768-32767)` | `Cel`   | 0.01  | `5`    |
| `21`  | `humidity`      | climate     | `(0-10000)`      | `%RH`   | 0.01  | `5`    |
| `22`  | `pressure`      | climate     | `(0-32767)`      | `hPa`   | 0.1   | `5`    |
| `23`  | `setpoint`      | climate     | `(-32768-32767)` | `Cel`   | 0.01  | `7`    |
| `30`  | `illuminance`   | environment | `(0-32767)`      | `lx`    | 10    | `5`    |
| `31`  | `soil_moisture` | environment | `(0-100)`        | `%`     | 1     | `5`    |
| `32`  | `co2`           | environment | `(0-10000)`      | `ppm`   | 1     | `5`    |
| `33`  | `pm25`          | environment | `(0-1000)`       | `ug/m3` | 1     | `5`    |
| `34`  | `pm10`          | environment | `(0-1000)`       | `ug/m3` | 1     | `5`    |
| `40`  | `motion`        | presence    | `(0-1)`          | none    | 1     | `5`    |
| `41`  | `contact`       | presence    | `(0-1)`          | none    | 1     | `5`    |
| `42`  | `occupancy`     | presence    | `(0-1)`          | none    | 1     | `5`    |
| `50`  | `angle`         | position    | `(0-360)`        | `deg`   | 1     | `7`    |
| `51`  | `speed`         | position    | `(-100-100)`     | `%`     | 1     | `7`    |
| `52`  | `distance`      | position    | `(0-32767)`      | `mm`    | 1     | `5`    |
| `60`  | `volume`        | sound       | `(0-100)`        | `%`     | 1     | `7`    |
| `61`  | `sound_level`   | sound       | `(0-140)`        | `dB`    | 1     | `5`    |
| `70`  | `battery`       | power       | `(0-100)`        | `%`     | 1     | `5`    |
| `71`  | `voltage`       | power       | `(0-32767)`      | `V`     | 0.01  | `5`    |
| `72`  | `current`       | power       | `(-32768-32767)` | `A`     | 0.001 | `5`    |
| `73`  | `power`         | power       | `(-32768-32767)` | `W`     | 1     | `5`    |
| `74`  | `frequency`     | power       | `(0-32767)`      | `Hz`    | 0.01  | `5`    |
| `80`  | `smoke`         | safety      | `(0-1)`          | none    | 1     | `5`    |
| `81`  | `gas`           | safety      | `(0-1)`          | none    | 1     | `5`    |
| `82`  | `water_leak`    | safety      | `(0-1)`          | none    | 1     | `5`    |

A measured value and its target are separate types, e.g. `temperature` and `setpoint`.

Values with a meaning:

- `switch`, `motion`: `1` is on / motion detected.
- `contact`: `1` is open, `0` closed.
- `occupancy`: `1` while someone is present, even if still.
- `smoke`, `gas`, `water_leak`: `1` is detected.
- `button`: `1` single press, `2` double press, `3` long press.
- `speed`: the sign is the direction; negative is reverse.
