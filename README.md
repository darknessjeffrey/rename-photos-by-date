# rename-photos-by-date

## The problem
Hundreds of photos named IMG_1234, DSC_0001, ... mean nothing, and finding a photo from a certain day is a chore.

## What it does
Renames every photo in a folder to the date and time it was last modified (`YYYY-MM-DD_HH-MM-SS`), so photos sort chronologically and you can tell when each one was taken at a glance. Files that would collide get a `-1`, `-2`, ... suffix.

## Requirements
- Linux / macOS
- `date`, `stat` (pre-installed)

## Usage
```bash
chmod +x rename-photos.sh
./rename-photos.sh [directory]
```

## Example
```bash
./rename-photos.sh ~/Pictures/vacation
```

## Example output
```
IMG_1234.jpg -> 2026-01-02_03-04-05.jpg
DSC_0001.png -> 2026-01-02_03-04-05.png

Renamed 2 photo(s) in /home/user/Pictures/vacation
```

Only `.jpg`, `.jpeg` and `.png` files are renamed. The date used is the file's modification time.

## License
MIT
