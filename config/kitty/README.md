# kitty Shortcuts

Custom keys from [`mappings.conf`](mappings.conf). kitty's default shortcuts stay active alongside these. `Shift + Enter` sends `Escape` then `Return` (set in [`kitty.conf`](kitty.conf)).

## Clipboard and scrollback

| Keys | Action |
| --- | --- |
| `` Ctrl + Shift + C `` | `copy_to_clipboard` |
| `` Ctrl + Shift + V `` | `paste_from_clipboard` |
| `` Ctrl + Shift + S `` | `paste_from_selection` |
| `` Shift + Insert `` | `paste_from_selection` |
| `` Ctrl + Shift + O `` | `pass_selection_to_program` |
| `` Ctrl + Shift + Up `` | `scroll_line_up` |
| `` Ctrl + Shift + K `` | `scroll_line_up` |
| `` Ctrl + Shift + Down `` | `scroll_line_down` |
| `` Ctrl + Shift + J `` | `scroll_line_down` |
| `` Ctrl + Shift + PageUp `` | `scroll_page_up` |
| `` Ctrl + Shift + PageDown `` | `scroll_page_down` |
| `` Ctrl + Shift + H `` | `show_scrollback` |
| `` Ctrl + Shift + E `` | `kitten hints` |
| `` Ctrl + Shift + U `` | `kitten unicode_input` |

## Windows

| Keys | Action |
| --- | --- |
| `` Ctrl + Shift + Enter `` | `new_window` |
| `` Ctrl + Shift + W `` | `close_window` |
| `` Ctrl + Shift + ] `` | `next_window` |
| `` Ctrl + Shift + [ `` | `previous_window` |
| `` Ctrl + Shift + F `` | `move_window_forward` |
| `` Ctrl + Shift + B `` | `move_window_backward` |
| `` Ctrl + Shift + ` `` | `move_window_to_top` |
| `` Ctrl + Shift + R `` | `start_resizing_window` |
| `` Ctrl + Shift + 1 `` | `first_window` |
| `` Ctrl + Shift + 2 `` | `second_window` |
| `` Ctrl + Shift + 3 `` | `third_window` |
| `` Ctrl + Shift + 4 `` | `fourth_window` |
| `` Ctrl + Shift + 5 `` | `fifth_window` |
| `` Ctrl + Shift + 6 `` | `sixth_window` |
| `` Ctrl + Shift + 7 `` | `seventh_window` |
| `` Ctrl + Shift + 8 `` | `eighth_window` |
| `` Ctrl + Shift + 9 `` | `ninth_window` |
| `` Ctrl + Shift + 0 `` | `tenth_window` |
| `` Ctrl + Shift + Alt + L `` | `resize_window narrower` |
| `` Ctrl + Shift + Alt + H `` | `resize_window wider` |
| `` Ctrl + Shift + Alt + K `` | `resize_window taller` |
| `` Ctrl + Shift + Alt + J `` | `resize_window shorter` |
| `` Ctrl + Shift + Escape `` | `kitty_shell window` |

## Tabs

| Keys | Action |
| --- | --- |
| `` Ctrl + Shift + Right `` | `next_tab` |
| `` Ctrl + Shift + Left `` | `previous_tab` |
| `` Ctrl + Shift + T `` | `new_tab` |
| `` Ctrl + Shift + Q `` | `close_tab` |
| `` Ctrl + Shift + . `` | `move_tab_forward` |
| `` Ctrl + Shift + , `` | `move_tab_backward` |
| `` Ctrl + Shift + Alt + T `` | `set_tab_title` |
| `` Ctrl + Alt + 1 `` | `goto_tab 1` |
| `` Ctrl + Alt + 2 `` | `goto_tab 2` |

## Layouts

| Keys | Action |
| --- | --- |
| `` Ctrl + Shift + L `` | `next_layout` |
| `` Ctrl + Alt + T `` | `goto_layout tall` |
| `` Ctrl + Alt + S `` | `goto_layout splits` |
| `` Ctrl + Shift + Alt + G `` | `goto_layout grid` |
| `` Ctrl + Alt + P `` | `last_used_layout` |

## Font, opacity and other

| Keys | Action |
| --- | --- |
| `` Ctrl + Shift + = `` | `change_font_size all +1.0` |
| `` Ctrl + Shift + - `` | `change_font_size all -1.0` |
| `` Ctrl + Shift + Backspace `` | `change_font_size all 0` |
| `` Ctrl + Shift + F6 `` | `change_font_size current 10.0` |
| `` Ctrl + Shift + F11 `` | `toggle_fullscreen` |
| `` Ctrl + Shift + F10 `` | `toggle_maximized` |
| `` Ctrl + Shift + F2 `` | `edit_config_file` |
| `` Ctrl + Shift + A, then M `` | `set_background_opacity +0.1` |
| `` Ctrl + Shift + A, then L `` | `set_background_opacity -0.1` |
| `` Ctrl + Shift + A, then 1 `` | `set_background_opacity 1` |
| `` Ctrl + Shift + A, then D `` | `set_background_opacity default` |
| `` Ctrl + Shift + Delete `` | `clear_terminal reset active` |
