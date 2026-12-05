# Gas and fire event IDs

CupCarbon's `dreadsensor` command reports only whether something is detected. The gas and fire sensors therefore use `areadsensor`, which returns the detected event ID and value.

Use the event ID as the event type:

- `16`–`99`: gas
- `100`–`199`: fire

The existing gas marker uses ID `16`. Assign a new fire marker an ID in the fire range, for example `100`. Event IDs must remain unique in the simulation. IDs outside these ranges are forwarded as `EVENT_ALERT` so they are not silently mislabeled.

The sensor sends one alert when an event first enters its sensing area. It resets after the event leaves, so a continuing event does not flood the network. The gateway and relay scripts forward the typed packet unchanged; the root server prints it to the CupCarbon console.
