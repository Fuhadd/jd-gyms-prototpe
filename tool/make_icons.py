"""Draw the launcher icons and launch images from text: the letters JD in Manrope
ExtraBold, slanted like the in-app badge, near-black on the brand green.

Run: uv run --with pillow python tool/make_icons.py
"""

import json
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
APP = ROOT / "app"
FONT = APP / "assets/fonts/Manrope-ExtraBold.ttf"
GREEN = (0x16, 0xC5, 0x16, 255)
INK = (0x0B, 0x0B, 0x0B, 255)
SLANT = 0.2  # same oblique Flutter applies for italic when no italic face is bundled
SS = 4  # draw at 4x and scale down for smooth edges


def letters(size: int, height_ratio: float) -> Image.Image:
    """Transparent square with JD centred, the cap height a share of the square."""
    big = size * SS
    font = ImageFont.truetype(str(FONT), 10)
    # Size the font so the cap height of "JD" matches the ratio.
    box = font.getbbox("JD")
    font = ImageFont.truetype(
        str(FONT), round(10 * big * height_ratio / (box[3] - box[1]))
    )
    layer = Image.new("RGBA", (big * 2, big * 2), (0, 0, 0, 0))
    ImageDraw.Draw(layer).text((big, big), "JD", font=font, fill=INK, anchor="mm")
    layer = layer.transform(
        layer.size, Image.AFFINE, (1, SLANT, -SLANT * big, 0, 1, 0), Image.BICUBIC
    )
    # Centre on the drawn pixels, not the font box, so the slant does not pull it sideways.
    l, t, r, b = layer.getbbox()
    out = Image.new("RGBA", (big, big), (0, 0, 0, 0))
    out.alpha_composite(
        layer.crop((l, t, r, b)), ((big - (r - l)) // 2, (big - (b - t)) // 2)
    )
    return out.resize((size, size), Image.LANCZOS)


def square(size: int) -> Image.Image:
    img = Image.new("RGBA", (size, size), GREEN)
    img.alpha_composite(letters(size, 0.34))
    return img


def circle(size: int) -> Image.Image:
    big = size * SS
    img = Image.new("RGBA", (big, big), (0, 0, 0, 0))
    pad = round(big * 0.04)
    ImageDraw.Draw(img).ellipse((pad, pad, big - pad, big - pad), fill=GREEN)
    img = img.resize((size, size), Image.LANCZOS)
    img.alpha_composite(letters(size, 0.32))
    return img


def ios() -> None:
    folder = APP / "ios/Runner/Assets.xcassets/AppIcon.appiconset"
    for entry in json.loads((folder / "Contents.json").read_text())["images"]:
        pts = float(entry["size"].split("x")[0])
        px = round(pts * int(entry["scale"][0]))
        # App Store icons must have no alpha channel.
        square(px).convert("RGB").save(folder / entry["filename"])
    launch = APP / "ios/Runner/Assets.xcassets/LaunchImage.imageset"
    for scale, name in (
        (1, "LaunchImage.png"),
        (2, "LaunchImage@2x.png"),
        (3, "LaunchImage@3x.png"),
    ):
        circle(96 * scale).save(launch / name)


def android() -> None:
    res = APP / "android/app/src/main/res"
    for density, mult in (
        ("mdpi", 1),
        ("hdpi", 1.5),
        ("xhdpi", 2),
        ("xxhdpi", 3),
        ("xxxhdpi", 4),
    ):
        folder = res / f"mipmap-{density}"
        folder.mkdir(exist_ok=True)
        circle(round(48 * mult)).save(folder / "ic_launcher.png")
        circle(round(48 * mult)).save(folder / "ic_launcher_round.png")
        # Adaptive icon foreground: 108dp canvas, letters inside the 66dp safe zone.
        letters(round(108 * mult), 0.22).save(folder / "ic_launcher_foreground.png")
        circle(round(96 * mult)).save(folder / "launch_image.png")


if __name__ == "__main__":
    ios()
    android()
    print("Icons written.")
