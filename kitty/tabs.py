from kitty.fast_data_types import GLFW_MOUSE_BUTTON_LEFT, GLFW_PRESS
from kitty.tabs import TabManager


def on_load(_, __):
    native = TabManager.handle_tab_bar_mouse

    def handle_mouse(tm, x, y, button, modifiers, action):
        if button == GLFW_MOUSE_BUTTON_LEFT and action == GLFW_PRESS:
            tm.recent_tab_bar_mouse_events.clear()  # Disable double-click actions.
            bar = tm.tab_bar
            tab = tm.tab_for_id(bar.tab_id_at(int(x), int(y)))
            if tab is not None:
                bar.cancel_selection()
                if tab is not tm.active_tab:
                    tm.set_active_tab(tab)
                return  # Skip kitty's tab drag.
        native(tm, x, y, button, modifiers, action)

    TabManager.handle_tab_bar_mouse = handle_mouse
