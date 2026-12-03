# MEO Open Specification: Device capability

Each entry in `caps` is a [capability type](#capability-type) number, e.g. `"caps": [1, 20]`. A capability is identified by its index in `caps`. Its value is a unsigned 16-bit integer.

## Capability type

Real value = `value` × scale. Range is the limit on the raw `value`. Access is what the type
allows; a device may support less, e.g. a read-only switch.

Each category owns a block of ten numbers (general `0`–`9`, light `10`–`19`, …); a new type takes
the next free number in its block.

| Value | Type            | Category    | Range            | Unit    | Scale | Access     |
|-------|-----------------|-------------|------------------|---------|-------|------------|
| `0`   | `generic`       | general     | `(-32768-32767)` | none    | 1     | read/write |
| `1`   | `switch`        | general     | `(0-1)`          | none    | 1     | read/write |
| `2`   | `button`        | general     | `(0-3)`          | none    | 1     | read       |
| `3`   | `trigger`       | general     | `(0-1)`          | none    | 1     | write      |
| `10`  | `brightness`    | light       | `(0-100)`        | `%`     | 1     | read/write |
| `11`  | `hue`           | light       | `(0-360)`        | `deg`   | 1     | read/write |
| `12`  | `saturation`    | light       | `(0-100)`        | `%`     | 1     | read/write |
| `13`  | `color_temp`    | light       | `(1000-10000)`   | `K`     | 1     | read/write |
| `20`  | `temperature`   | climate     | `(-32768-32767)` | `Cel`   | 0.01  | read       |
| `21`  | `humidity`      | climate     | `(0-10000)`      | `%RH`   | 0.01  | read       |
| `22`  | `pressure`      | climate     | `(0-32767)`      | `hPa`   | 0.1   | read       |
| `23`  | `setpoint`      | climate     | `(-32768-32767)` | `Cel`   | 0.01  | read/write |
| `30`  | `illuminance`   | environment | `(0-32767)`      | `lx`    | 10    | read       |
| `31`  | `soil_moisture` | environment | `(0-100)`        | `%`     | 1     | read       |
| `32`  | `co2`           | environment | `(0-10000)`      | `ppm`   | 1     | read       |
| `33`  | `pm25`          | environment | `(0-1000)`       | `ug/m3` | 1     | read       |
| `40`  | `motion`        | presence    | `(0-1)`          | none    | 1     | read       |
| `41`  | `contact`       | presence    | `(0-1)`          | none    | 1     | read       |
| `50`  | `angle`         | position    | `(0-360)`        | `deg`   | 1     | read/write |
| `51`  | `speed`         | position    | `(-100-100)`     | `%`     | 1     | read/write |
| `52`  | `distance`      | position    | `(0-32767)`      | `mm`    | 1     | read       |
| `60`  | `volume`        | sound       | `(0-100)`        | `%`     | 1     | read/write |
| `61`  | `sound_level`   | sound       | `(0-140)`        | `dB`    | 1     | read       |
| `70`  | `battery`       | power       | `(0-100)`        | `%`     | 1     | read       |
| `71`  | `voltage`       | power       | `(0-32767)`      | `V`     | 0.01  | read       |
| `72`  | `current`       | power       | `(-32768-32767)` | `A`     | 0.001 | read       |
| `73`  | `power`         | power       | `(-32768-32767)` | `W`     | 1     | read       |

Values with a meaning:

- `switch`, `motion`: `1` is on / motion detected.
- `contact`: `1` is open, `0` closed.
- `button`: `0` released, `1` single press, `2` double press, `3` long press.
- `trigger`: writing `1` performs the action once, e.g. a beep; it reads back `0`. Unlike a
  level such as `volume`, it holds no state.
- `speed`: the sign is the direction; negative is reverse.
