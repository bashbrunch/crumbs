from src.core.bridge import Bridge

from webview import create_window, settings, start

def _update_settings():
  settings['DRAG_REGION_SELECTOR'] = '.drag-zone'

def setup_window():
  bridge = Bridge()
  window = create_window(
    title="Crumbs by BashBrunch",
    url="http://127.0.0.1:52109",
    js_api=bridge,
    width=900,
    height=600,
    min_size=(750, 500),
    transparent=True,
    frameless=True,
    easy_drag=False,
  )

  _update_settings()
  bridge.window = window

def start_window():
  start(icon="logo.png")

