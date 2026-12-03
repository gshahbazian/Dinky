# fork changes

a personal fork of [mikker/dinky](https://github.com/mikker/Dinky), built and run locally on one
mac and rebased onto upstream releases. why it differs:

- **every window is reachable from the keyboard.** floating windows matter as much as tiled ones,
  so focus commands and focus repair treat them the same
- **focus moves the way i expect.** directional focus, back-and-forth and app switching go to the
  window i meant, right away, and the pointer follows focus across displays
- **a single window stays readable on a wide display** instead of stretching edge to edge
- **borders mark the window that actually has focus**, not whatever floats on top
- **quitting doesn't rearrange my desktop**, so restarting dinky after a rebuild is harmless
- **no sparkle and no update or release tooling.** i build this myself, so it should never call
  out or replace itself with an upstream build
