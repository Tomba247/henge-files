# Henge 0.3.0 (101.153)

## Since 101.150
- Holding to select in the terminal works again with the new scrolling: drag to extend it, and the Copy menu shows when you let go
- Claude Code finds git: every Henge tool (git, clang, python3, grep...) is visible in /henge/bin to programs that look before they start one
- Saving to GitHub twice within a minute works (Henge no longer reuses GitHub's old answer)
- Review fixes: a tool starting a copy of itself can't hang; the reserve follows the code area's size; #! script options (-e, -u, env -S) kept; ignored signals stay ignored; Henge's own commands come before Toolkit ones of the same name; selection picks the row under the finger

# Henge 0.3.0 (101.150)

Built and tested on an iPhone, in Henge itself.

## What's new

### Terminal
- History scrolls with iOS's own scrolling: it follows your finger, flicks glide, and it bounces at the top and bottom with the usual scroll bar
- pg↑ and pg↓ keys in the row above the keyboard
- Hardware keyboards: Page Up/Down, Shift+↑/↓ and Fn+↑/↓ scroll a screen at a time
- Full-screen programs still get Page Up/Down and scroll themselves

### Running programs and tools
- Tools such as clang and sh stay loaded and are reused, so long builds no longer use up the code area
- 512 MB of the code area is kept back so a build can still run after a big program
- Commands in Projects/Toolkit/bin work by name, and `#!` scripts run by name
- Each tool load is logged with its full path and how much of the code area is in use

### Crashes and diagnosis
- Crash logger: when a program crashes, Henge's log shows the signal, the thread and the call frames (image + offset), and then the program's own handler runs as before
- program_command and stop_program say when Henge went to the background during a run, since iOS can drop GPU work then

## Known issues
- The 1.5 GB code area is never given back while Henge is open (iOS won't make memory runnable again once it's been writable). After a long session, restart Henge.
- Starting a MoltenVK (Vulkan) program a second time in one launch can end the terminal. Programs that use Metal directly are not affected.
- Keep Henge on screen while a program draws with the GPU.

## Installation
Sideload Henge.ipa with SideStore or AltStore over your current Henge.
