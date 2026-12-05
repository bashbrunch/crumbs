from webview import Window

class Bridge:
  window: Window

  def close_window(self):
    self.window.destroy()
    exit(0)

  def toggle_fullscreen(self):
    self.window.toggle_fullscreen()

