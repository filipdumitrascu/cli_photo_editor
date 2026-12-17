# cli_photo_editor

A command-line image editor in C for grayscale and color images in the Netpbm formats
(PGM and PPM, both ASCII and binary). It supports selections, cropping, rotation,
convolution filters, histograms and histogram equalization, with manual memory
management that runs leak-free under Valgrind.

## Build and run

```bash
make build
./image_editor
```

Commands are read from standard input, one per line.

## Commands

| Command | Effect |
|---|---|
| `LOAD <file>` | load a PGM (`P2`/`P5`) or PPM (`P3`/`P6`) image |
| `SELECT <x1> <y1> <x2> <y2>` | select a rectangular region |
| `SELECT ALL` | select the whole image |
| `CROP` | crop the image to the current selection |
| `ROTATE <angle>` | rotate the whole image, or a square selection, by ±90, ±180, ±270 or ±360 degrees |
| `APPLY <filter>` | apply `EDGE`, `SHARPEN`, `BLUR` or `GAUSSIAN_BLUR` to the selection (color images) |
| `HISTOGRAM <stars> <bins>` | print the histogram of a grayscale image |
| `EQUALIZE` | equalize a grayscale image |
| `SAVE <file> [ascii]` | save the image, in binary by default or in ASCII |
| `EXIT` | free all memory and exit |

## Example

```
LOAD photo.ppm
SELECT 10 10 50 40
APPLY SHARPEN
SELECT ALL
ROTATE 90
SAVE edited.ppm
EXIT
```

## Implementation notes

- Filters are 3x3 convolution kernels applied only inside the selection, with values clamped to [0, 255].
- Rotations use a temporary matrix and one general index formula for 90, 180 and 270 degrees.
- Every allocation is checked with a `DIE` macro, for defensive programming.
