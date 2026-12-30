# MEO Open Specification: Radio proxy

A radio proxy lends its radio to a hub that has none, such as a virtual hub. It forwards raw
messages over MQTT; the hub interprets them.

The proxy connects to the hub's broker, over TLS when that is outside its local network, with its
own credentials, and may only use its own topics. Its MQTT client ID is `{nodeId}:{proxyId}`.
Payloads are JSON.

- `{nodeId}`: the hub's ID, a UUID in lowercase with hyphens. It stays the same when the hub moves
  to another host.
- `{proxyId}`: an integer from `1` to `65535`, written in decimal without leading zeros, and unique
  within the hub. The hub assigns it at setup; `0` means none is set.

A proxy belongs to one hub.

## State

`meo/v1/node/{nodeId}/proxy/{proxyId}/state`: proxy → hub, retained. Published on every connect:

```json
{"online": true, "model": "NanoC6", "fwVersion": "1.0.0", "radios": ["zigbee"]}
```

`{"online": false}` is the proxy's MQTT will.

## Zigbee

The proxy is the coordinator of its own network, and keeps it running while the hub is
unreachable. Joining is closed after boot.

- `addr`: the device's IEEE address, 16 lowercase hex digits.
- `endpoint`: endpoint on the device; `0` is the Zigbee device object (ZDO).
- `cluster`: cluster ID.
- `data`: the raw ZCL or ZDO frame, in lowercase hex.

### `meo/v1/node/{nodeId}/proxy/{proxyId}/zigbee/req`

Hub → proxy, not retained.

| `op` | Does                                                | Example                                                                                          |
|------|-----------------------------------------------------|--------------------------------------------------------------------------------------------------|
| `1`  | Opens joining for `duration` seconds; `0` closes it | `{"seq": 1, "op": 1, "duration": 180}`                                                           |
| `2`  | Removes a device from the network                   | `{"seq": 2, "op": 2, "addr": "00158d0001a2b3c4"}`                                                |
| `3`  | Sends a frame to a device                           | `{"seq": 3, "op": 3, "addr": "00158d0001a2b3c4", "endpoint": 1, "cluster": 6, "data": "010101"}` |

`duration` is at most `254`. `seq` is a non-negative integer chosen by the hub; a message without
a valid one is dropped.

### `meo/v1/node/{nodeId}/proxy/{proxyId}/zigbee/res`

Proxy → hub, not retained. Echoes `seq`:

```json
{"seq": 3, "ok": true}
{"seq": 3, "ok": false, "error": 3}
```

For `op` `3`, `ok` means the device received the frame. Its answer, if any, is a `message`
notification. The proxy takes one frame at a time per device, endpoint and cluster, and answers `4`
to another.

| `error` | Meaning                               |
|---------|---------------------------------------|
| `1`     | Invalid request                       |
| `2`     | Unknown device                        |
| `3`     | The device did not confirm receipt    |
| `4`     | The proxy is busy or its radio failed |

### `meo/v1/node/{nodeId}/proxy/{proxyId}/zigbee/notify`

Proxy → hub, not retained.

```json
{"event": "joined", "addr": "00158d0001a2b3c4"}
{"event": "left", "addr": "00158d0001a2b3c4"}
{"event": "message", "addr": "00158d0001a2b3c4", "endpoint": 1, "cluster": 1026, "data": "180a0a0000292909"}
```

The proxy answers ZDO requests from devices itself, and forwards only their ZDO responses. The hub
answers ZCL commands.

## Lost connection

Requests and notifications are never queued or replayed. After a reconnect, the hub reads the
values it needs again.
