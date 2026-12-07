# st

st is a simple terminal emulator for X which sucks less. This is a downstream
fork; see more information at <https://st.suckless.org/>.

## Dependencies

* Meson (build-time)
* scdoc (optional, build-time)
* ncurses (optional, build-time)
* Xlib
* Xft
* Fontconfig

## Installation

```
meson setup build
ninja -C build
ninja -C build install
```
