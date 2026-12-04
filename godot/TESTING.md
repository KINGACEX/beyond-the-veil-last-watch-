# Godot Prototype Validation

This checklist is for the current movement sandbox only. Passing it does not mean the game is production-ready.

## Before testing
- Open the `godot/` directory in the Godot 4.x editor.
- Confirm the editor reports no parse errors.
- Run the main scene from the editor.

## Desktop checks
- [ ] Player appears above the floor and settles without falling through.
- [ ] W/A/S/D move relative to the camera's horizontal direction.
- [ ] Shift sprints; releasing Shift returns to walking.
- [ ] Space jumps only while grounded.
- [ ] Player rotation follows movement without abrupt snapping.
- [ ] Hold right mouse button and move the mouse to orbit the camera; release to restore the cursor.
- [ ] Camera pitch stays within its configured limits.
- [ ] Player remains inside the floor collision area.
- [ ] No script errors or repeated warnings appear during a 2-minute run.

## Android checks
- [ ] Export/install a debug build on a physical Android device.
- [ ] Direction buttons move the player in all four directions.
- [ ] Jump and run buttons work, including release behavior.
- [ ] Drag in the upper-right area to look around; lower-right action buttons remain usable.
- [ ] Controls remain usable in both portrait and landscape only if both are intended.
- [ ] Verify UI scale, safe areas, frame rate, heat, and battery use on the target device.

## Known limitations
- The current character and floor are primitive test geometry.
- Camera look is a basic prototype; sensitivity, touch-region usability, and device behavior require testing.
- No combat, mission, narrative, save system, streaming, or authored world is implemented.
- Android export and runtime behavior are not yet verified.

Record device, Godot version, renderer, export settings, failures, and reproduction steps before treating a check as passed.
