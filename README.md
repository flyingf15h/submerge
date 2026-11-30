# Submerge 2.0 for Plasma 5

This branch is for **KDE Plasma 5.27**. Use the [Plasma 5 release archive](../../releases/tag/v2.0-plasma5), not the bundle from [`main` (Plasma 6)](../../tree/main).

## What's different from Plasma 6?

| Area | Plasma 5 | Plasma 6 |
| --- | --- | --- |
| Appearance | The same pond and HUD layout, with slightly different glows and foreground blur. Ripples can be coarser on battery. | Slightly different glows and blur; ripples stay at full detail on battery. |
| Battery HUD | Adds watts, estimated time to full when available, and a red **DGPU ON** badge when the discrete GPU is awake. Watts and the badge can also appear on the lock screen. | Shows charge percentage, power state, and time remaining without those extra readouts. |
| GPU HUD | On supported hardware, identifies the busier GPU and shows its load. Discrete NVIDIA load is sampled only when the GPU is already awake and the computer is on AC power. | Shows a general GPU load reading, with an Intel integrated-GPU reading on supported systems. |
| Pause controls | Adds a manual **Paused** switch and an option to **always hold a still frame on battery**, even with no windows open. | Has the shared automatic pause rules, without these two switches. |
| Multiple monitors | Pauses behind maximized or fullscreen windows per monitor. You can also choose to animate only the screen in use. | A maximized or fullscreen window can pause the pond on other monitors. No active-screen-only option. |
| Lock and sign-in screens | Uses the Plasma 5 Breeze controls. | Uses the Plasma 6 Breeze controls. |

## Customize the wallpaper

Right-click the desktop → **Configure Desktop and Wallpaper** → **Wallpaper** → **Submerge**. You can adjust fish count, size and speed, change HUD text and text size, toggle effects, and set the normal and lower frame rates and pause options under **Performance**.
