def on_tab_bar_dirty(_, __, data):
    tm = data["tab_manager"]
    e = tm.recent_tab_bar_mouse_events
    if e.maxlen != 2:
        tm.recent_tab_bar_mouse_events = type(e)(e, maxlen=2)
