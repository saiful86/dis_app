"""Generate draft Play Store graphics from the app's existing brand art."""
import os
from PIL import Image, ImageDraw, ImageFont

ROOT = r"C:\Programming\Flutter\Resources\dis_mobile"
OUT = os.path.join(ROOT, "store")
os.makedirs(OUT, exist_ok=True)

BLUE = (61, 99, 201)          # #3D63C9 - adaptive icon background, official mark blue
BLUE_DARK = (30, 56, 133)     # #1E3885
BLUE_LIGHT = (79, 124, 232)   # #4F7CE8

FG = os.path.join(ROOT, "android/app/src/main/res/mipmap-xxxhdpi/ic_launcher_foreground.png")
ROBOTO_B = os.path.join(ROOT, "assets/fonts/Roboto-Bold.ttf")
WS_SB = os.path.join(ROOT, "assets/fonts/WorkSans-SemiBold.ttf")
WS_M = os.path.join(ROOT, "assets/fonts/WorkSans-Medium.ttf")


def white_mark(size):
    """Extract the white DIS mark from the adaptive-icon foreground, as RGBA."""
    im = Image.open(FG).convert("RGBA")
    px = im.load()
    w, h = im.size
    out = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    op = out.load()
    for y in range(h):
        for x in range(w):
            r, g, b, a = px[x, y]
            if a > 40:
                # luminance -> alpha, so the white artwork survives, blue drops out
                lum = (0.299 * r + 0.587 * g + 0.114 * b) / 255.0
                v = max(0.0, (lum - 0.42) / 0.58)
                if v > 0.02:
                    op[x, y] = (255, 255, 255, int(255 * min(1.0, v) * (a / 255.0)))
    out = out.crop(out.getbbox())
    scale = size / max(out.size)
    return out.resize((max(1, int(out.width * scale)), max(1, int(out.height * scale))),
                      Image.LANCZOS)


# ---------------------------------------------------------------- 512 icon
def build_icon():
    S = 512
    icon = Image.new("RGB", (S, S), BLUE)
    d = ImageDraw.Draw(icon)
    # soft radial lift so the flat blue does not look dead in the listing grid
    glow = Image.new("L", (S, S), 0)
    gd = ImageDraw.Draw(glow)
    for i in range(60):
        r = int(S * 0.75 * (1 - i / 60))
        gd.ellipse([S // 2 - r, S // 2 - r - 30, S // 2 + r, S // 2 + r - 30], fill=int(i * 0.6))
    icon = Image.composite(Image.new("RGB", (S, S), BLUE_LIGHT), icon, glow)

    mark = white_mark(int(S * 0.74))
    icon.paste(mark, ((S - mark.width) // 2, (S - mark.height) // 2), mark)
    icon.save(os.path.join(OUT, "play_icon_512.png"))
    print("wrote play_icon_512.png", icon.size, icon.mode)


# ------------------------------------------------------- 1024x500 feature graphic
def build_feature():
    W, H = 1024, 500
    g = Image.new("RGB", (W, H), BLUE)
    px = g.load()
    for y in range(H):
        for x in range(W):
            t = (x / W) * 0.65 + (y / H) * 0.35
            px[x, y] = (
                int(BLUE_DARK[0] + (BLUE_LIGHT[0] - BLUE_DARK[0]) * t),
                int(BLUE_DARK[1] + (BLUE_LIGHT[1] - BLUE_DARK[1]) * t),
                int(BLUE_DARK[2] + (BLUE_LIGHT[2] - BLUE_DARK[2]) * t),
            )
    # faint concentric rings echoing the circular mark
    ov = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    od = ImageDraw.Draw(ov)
    cx, cy = 250, 250
    for r in range(180, 520, 44):
        od.ellipse([cx - r, cy - r, cx + r, cy + r], outline=(255, 255, 255, 16), width=2)
    g = Image.alpha_composite(g.convert("RGBA"), ov).convert("RGB")

    mark = white_mark(300)
    g.paste(mark, (cx - mark.width // 2, cy - mark.height // 2), mark)

    d = ImageDraw.Draw(g)
    f_title = ImageFont.truetype(ROBOTO_B, 54)
    f_sub = ImageFont.truetype(WS_SB, 29)
    f_small = ImageFont.truetype(WS_M, 23)

    x = 470
    d.text((x, 150), "Disability", font=f_title, fill=(255, 255, 255))
    d.text((x, 210), "Information System", font=f_title, fill=(255, 255, 255))
    d.text((x, 292), "Department of Social Services", font=f_sub, fill=(214, 226, 255))
    d.text((x, 332), "Government of Bangladesh", font=f_sub, fill=(214, 226, 255))
    d.line([(x, 382), (x + 64, 382)], fill=(255, 255, 255), width=3)
    d.text((x, 400), "Registration  •  Disability ID  •  Services", font=f_small, fill=(186, 205, 250))

    # guard: nothing critical may sit within 48px of any edge
    right = max(d.textlength(s, font=f) for s, f in
                [("Information System", f_title), ("Department of Social Services", f_sub),
                 ("Registration  •  Disability ID  •  Services", f_small)]) + x
    assert right < W - 48, f"text overflows safe area: {right}"

    g.save(os.path.join(OUT, "feature_graphic_1024x500.png"))  # RGB = no alpha, as Play requires
    print("wrote feature_graphic_1024x500.png", g.size, g.mode)


build_icon()
build_feature()
