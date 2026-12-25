# MEO Open Specification: Device info

Part of the common device model: every hub integration maps its devices to it.

## Device info field

| Field           | Required | Meaning                                                                                                              |
|-----------------|----------|----------------------------------------------------------------------------------------------------------------------|
| `devId`         | yes      | Stable unique identity, assigned at provisioning; never renamed or reused                                            |
| `name`          | no       | Human label given by the user; free text, may change                                                                 |
| `desc`          | no       | Free-text note about the device                                                                                      |
| `macAddr`       | no       | Hardware MAC address reported by the device                                                                          |
| `source`        | yes      | Who the edge talks to for this device; see [Source](#source)                                                         |
| `transportType` | yes      | Physical link of the device; see [Transport type](#transport-type)                                                   |
| `model`         | yes      | Product model set by the firmware                                                                                    |
| `fwVersion`     | yes      | Firmware version reported by the device; `0.0.0` if unset                                                            |
| `props`         | yes      | Ordered list of the device's property types and access; see [Property](specs__dev_prop.md)                           |
| `acts`          | yes      | Ordered list of the device's action types; see [Action](specs__dev_act.md)                                           |

### Source

| Value     | Source                                          |
|-----------|-------------------------------------------------|
| `native`  | MEO device, talking to the edge directly        |
| `esphome` | ESPHome device, through its native API          |
| `ha`      | Home Assistant entity, through the HA addon     |

### Transport type

| Value | Transport         |
|-------|-------------------|
| `0`   | Generic (unknown) |
| `1`   | Wi-Fi LAN         |
| `2`   | BLE               |
| `3`   | Zigbee            |
| `4`   | LoRa              |
| `5`   | Matter            |
| `20`  | RS485             |
| `21`  | RS232             |
