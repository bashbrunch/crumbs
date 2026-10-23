from webview import create_window, start, settings

class Bridge:
  def __init__(self, window):
    self.window = window

  def close_window(self):
    self.window.destroy()
    exit(0)

  def toggle_fullscreen(self):
    self.window.toggle_fullscreen()

def main():
  window = create_window(
    title="Crumbs by BashBrunch",
    url="http://127.0.0.1:52109",
    width=900,
    height=600,
    transparent=True,
    frameless=True,
    easy_drag=False,
  )

  window._js_api = Bridge(window)
  settings['DRAG_REGION_SELECTOR'] = '.drag-zone'
  start()

