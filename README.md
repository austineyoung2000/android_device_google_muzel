![Muzel · Resurrected Remix rr-17.0 · Pixel 10, Pixel 10 Pro and Pixel 10 Pro XL](art/Muzel-RR-17.gif)

# Muzel device tree for Resurrected Remix

| Device | Codename | Build target |
| --- | --- | --- |
| Pixel 10 | `frankel` | `rr_frankel` |
| Pixel 10 Pro | `blazer` | `rr_blazer` |
| Pixel 10 Pro XL | `mustang` | `rr_mustang` |

## Pixel Essentials test branch

Mustang, Blazer and Frankel set `TARGET_ENABLE_RR_PIXEL_ADAPTIVE := true` before inheriting the common product. Use the matching `rr-17.0-pixel-adaptive` branches of [Pixel Essentials](https://github.com/austineyoung2000/pixel-essentials/tree/rr-17.0-pixel-adaptive) and [Settings](https://github.com/austineyoung2000/packages_apps_Settings/tree/rr-17.0-pixel-adaptive). Change the flag to `false` in a device makefile to omit the touch app and the Adaptive Sound fallback for that product. Adaptive Vibration remains diagnostic only.
