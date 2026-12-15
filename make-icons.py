from pathlib import Path
from PIL import Image, ImageDraw

OUT = Path(__file__).resolve().parent / "icons"
OUT.mkdir(parents=True, exist_ok=True)

BLUE = (79, 110, 247, 255)
WHITE = (255, 255, 255, 255)


def make_icon(size: int) -> Image.Image:
    scale = 4
    s = size * scale
    img = Image.new("RGBA", (s, s), BLUE)
    d = ImageDraw.Draw(img)

    cx = cy = s / 2
    r = s * 0.255
    ring_w = int(s * 0.052)
    d.ellipse([cx - r, cy - r, cx + r, cy + r], outline=WHITE, width=ring_w)

    hand_w = int(s * 0.042)
    # 时针（指向上方 12 点）
    d.line([(cx, cy), (cx, cy - r * 0.52)], fill=WHITE, width=hand_w)
    # 分针（指向右侧略下，约 4 点方向）
    d.line([(cx, cy), (cx + r * 0.40, cy + r * 0.28)], fill=WHITE, width=hand_w)
    hub = hand_w * 1.1
    d.ellipse([cx - hub, cy - hub, cx + hub, cy + hub], fill=WHITE)

    return img.resize((size, size), Image.LANCZOS)


for size in (192, 512):
    make_icon(size).save(OUT / f"icon-{size}.png")

print("icons written to", OUT)
