![Muzel · Resurrected Remix rr-17.0 · Pixel 10, Pixel 10 Pro and Pixel 10 Pro XL](art/Muzel-RR-17.gif)

# Muzel device tree for Resurrected Remix

Google announced the Pixel 10, Pixel 10 Pro and Pixel 10 Pro XL on August 20, 2025. All three went on sale on August 28, 2025.

| Device | Codename | Build target |
| --- | --- | --- |
| Pixel 10 | `frankel` | `rr_frankel` |
| Pixel 10 Pro | `blazer` | `rr_blazer` |
| Pixel 10 Pro XL | `mustang` | `rr_mustang` |

## Device specifications

| Platform | All three models |
| --- | --- |
| SoC | Google Tensor G5 |
| CPU | 8 cores (1 × Cortex-X4, 5 × Cortex-A725, 2 × Cortex-A520) |
| GPU | PowerVR DXT-48-1536 |
| Launch OS | Android 16 |

### Google Pixel 10 (frankel)

| Specification | Details |
| --- | --- |
| RAM | 12 GB |
| Storage | 128 GB / 256 GB |
| Battery (typical) | 4,970 mAh |
| Dimensions | 152.8 × 72.0 × 8.6 mm |
| Weight | 204 g |
| Display | 6.3-inch OLED, 1080 × 2424, 60–120 Hz |
| Rear cameras | 48 MP wide, 13 MP ultrawide, 10.8 MP 5× telephoto |
| Front camera | 10.5 MP |

### Google Pixel 10 Pro (blazer)

| Specification | Details |
| --- | --- |
| RAM | 16 GB |
| Storage | 128 GB / 256 GB / 512 GB / 1 TB |
| Battery (typical) | 4,870 mAh |
| Dimensions | 152.8 × 72.0 × 8.6 mm |
| Weight | 207 g |
| Display | 6.3-inch LTPO OLED, 1280 × 2856, 1–120 Hz |
| Rear cameras | 50 MP wide, 48 MP ultrawide, 48 MP 5× telephoto |
| Front camera | 42 MP |

### Google Pixel 10 Pro XL (mustang)

| Specification | Details |
| --- | --- |
| RAM | 16 GB |
| Storage | 256 GB / 512 GB / 1 TB |
| Battery (typical) | 5,200 mAh |
| Dimensions | 162.8 × 76.6 × 8.5 mm |
| Weight | 232 g |
| Display | 6.8-inch LTPO OLED, 1344 × 2992, 1–120 Hz |
| Rear cameras | 50 MP wide, 48 MP ultrawide, 48 MP 5× telephoto |
| Front camera | 42 MP |

Storage options vary by market.

## Pixel Essentials adaptive features

All three RR products opt in through `TARGET_ENABLE_RR_PIXEL_ADAPTIVE`. [Adaptive Sound](https://github.com/austineyoung2000/pixel-essentials/blob/rr-17.0/adaptive/ADAPTIVE_SOUND.md) uses the existing presigned Android System Intelligence package. Adaptive Touch uses the existing Google touch service. For Adaptive Vibration, follow the [firmware staging instructions](https://github.com/austineyoung2000/pixel-essentials/tree/rr-17.0/haptics) before building. The runtime is local to the build machine. Set the flag to `false` before inheriting the common product to omit all three integrations.

## Sources

- [Google Pixel hardware specifications](https://support.google.com/pixelphone/answer/7158570?hl=en)
- [Google announcement for Pixel 10, Pixel 10 Pro and Pixel 10 Pro XL](https://blog.google/products-and-platforms/devices/pixel/google-pixel-10-pro-xl/)
- [Tensor G5 CPU and GPU specifications](https://nanoreview.net/en/soc/google-tensor-g5)
