import json
import gi

gi.require_version("NM", "1.0")
from gi.repository import NM

client = NM.Client.new(None)
active = [
    c for c in client.get_active_connections()
    if c.get_state() == NM.ActiveConnectionState.ACTIVATED
]

vpn = any(c.get_vpn() for c in active)
wifi = next((c for c in active
             if c.get_connection_type() == "802-11-wireless"), None)
wired = any(c.get_connection_type() == "802-3-ethernet" for c in active)

tooltip = ""
state = "vpn" if vpn else "connected"

if wifi:
    text = ""
    ap = wifi.get_devices()[0].get_active_access_point()
    if ap and ap.get_ssid():
        tooltip = ap.get_ssid().get_data().decode(errors="replace")
elif wired:
    text = "󰇄  Wired"
elif not client.wireless_get_enabled():
    text, state = "⚠  Disabled", "disabled"
else:
    text, state = "⚠  Disconnected", "disconnected"

if vpn:
    text = "󱂇  " + text

print(json.dumps({"text": text, "class": state, "tooltip": tooltip}))
