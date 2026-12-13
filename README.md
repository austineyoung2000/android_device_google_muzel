![Muzel · Resurrected Remix rr-17.0 · Pixel 10, Pixel 10 Pro and Pixel 10 Pro XL](art/Muzel-RR-17.gif)

# Muzel device tree for Resurrected Remix

| Device | Codename | Build target |
| --- | --- | --- |
| Pixel 10 | `frankel` | `rr_frankel` |
| Pixel 10 Pro | `blazer` | `rr_blazer` |
| Pixel 10 Pro XL | `mustang` | `rr_mustang` |

## Pixel Essentials adaptive features

All three RR products opt in through `TARGET_ENABLE_RR_PIXEL_ADAPTIVE`. [Adaptive Sound](https://github.com/austineyoung2000/pixel-essentials/blob/rr-17.0/adaptive/ADAPTIVE_SOUND.md) uses the existing presigned Android System Intelligence package. Adaptive Touch uses the existing Google touch service. For Adaptive Vibration, follow the [firmware staging instructions](https://github.com/austineyoung2000/pixel-essentials/tree/rr-17.0/haptics) before building. The runtime is local to the build machine. Set the flag to `false` before inheriting the common product to omit all three integrations.
