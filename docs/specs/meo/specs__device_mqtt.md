# MEO Open Specification: Edge to device MQTT

For MEO devices only: the protocol between the edge's `meo` integration and the device firmware.

`{devId}` is the [`devId`](../specs__dev_info.md) the edge sent the device during provisioning, a
lowercase UUID with hyphens. Payloads are JSON.

## Edge to device topic.

### `meo/v1/device/{devId}/req`

- Direction: edge → device
- Retained: no

Read the value of a property:

```json
{"seq": 3, "op": 1, "prop": 0}
```

Write a value to a property:

```json
{"seq": 4, "op": 2, "prop": 0, "value": 1}
```

Invoke an action:

```json
{"seq": 5, "op": 3, "act": 0, "value": 3}
```

- `seq`: non-negative integer chosen by the edge; the device echoes it in the reply.
- `op`: see [Operation](#operation).
- `prop`: index of the property in the device's `props`.
- `act`: index of the action in the device's `acts`.
- `value`: signed 16-bit integer; optional for invoke, `0` when absent.

A message without a valid `seq` is dropped without a reply.

### `meo/v1/device/{devId}/res`

- Direction: device → edge
- Retained: no

Reply to a read or write; `value` is the property's current value:

```json
{"seq": 4, "ok": true, "value": 1}
```

Reply to an invoke:

```json
{"seq": 5, "ok": true}
```

Error reply; see [Error code](#error-code):

```json
{"seq": 4, "ok": false, "error": 2}
```

### `meo/v1/device/{devId}/notify`

- Direction: device → edge
- Retained: no

Value of a property with notify access, sent by the device on its own:

```json
{"prop": 1, "value": 2345}
```

With read access it is the property's new value; without, it is an event, e.g. a button press.

## Operation

| Value | Op       | Target |
|-------|----------|--------|
| `1`   | `read`   | `prop` |
| `2`   | `write`  | `prop` |
| `3`   | `invoke` | `act`  |

## Error code

| Value | Error              | Meaning                                                       |
|-------|--------------------|---------------------------------------------------------------|
| `1`   | `bad_request`      | Missing or invalid `op`, `prop`, `act` or `value`             |
| `2`   | `unknown_index`    | `prop` or `act` is not an index in `props` or `acts`          |
| `3`   | `handle_failed`    | The device's handler failed                                   |
| `4`   | `op_not_supported` | The property has no read or write access for this op          |
