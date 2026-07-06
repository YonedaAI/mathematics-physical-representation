#!/usr/bin/env python3
"""Designed cover card for Rung II: Polylogarithms and Iterated Propagation.
Dark gradient + rendered title + a five-term pentagon (Li2 five-term relation)
motif + a dilogarithm curve + category/rung tag. Output: images/<topic>.png (1200x630)."""
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon, FancyArrowPatch
from matplotlib.collections import LineCollection

W, H = 1200, 630
DPI = 100
fig = plt.figure(figsize=(W / DPI, H / DPI), dpi=DPI)
ax = fig.add_axes([0, 0, 1, 1])
ax.set_xlim(0, 1)
ax.set_ylim(0, 1)
ax.axis("off")

# ---- vertical gradient background (deep indigo -> near-black) ----
top = np.array([0.10, 0.09, 0.20])
bot = np.array([0.02, 0.02, 0.05])
grad = np.linspace(0, 1, 512).reshape(-1, 1)
img = (top * (1 - grad) + bot * grad).reshape(-1, 1, 3)
img = np.repeat(img, 8, axis=1)
ax.imshow(img, extent=[0, 1, 0, 1], aspect="auto", origin="upper", zorder=0)

# ---- faint dilogarithm-like curve across the card ----
xs = np.linspace(0.02, 0.98, 400)
# Li2-ish shape via a smooth increasing concave curve, purely decorative
ys = 0.16 + 0.10 * (xs ** 0.6) + 0.02 * np.sin(6 * xs)
ax.plot(xs, ys, color=(0.45, 0.55, 0.95), lw=2.2, alpha=0.30, zorder=1)

# ---- five-term pentagon motif (5 points -> five-term relation) ----
cx, cy, R = 0.845, 0.66, 0.115
ang = np.linspace(0, 2 * np.pi, 6)[:-1] + np.pi / 2
px = cx + R * np.cos(ang)
py = cy + R * (H / W) * np.sin(ang) * (W / H) * 0.62  # slight vertical squeeze
pts = np.column_stack([px, py])
# all chords (cross-ratios among the five points)
segs = []
for i in range(5):
    for j in range(i + 1, 5):
        segs.append([pts[i], pts[j]])
lc = LineCollection(segs, colors=[(0.55, 0.65, 1.0)], linewidths=1.0, alpha=0.35, zorder=2)
ax.add_collection(lc)
ax.add_patch(Polygon(pts, closed=True, fill=False, edgecolor=(0.7, 0.8, 1.0),
                     lw=1.8, alpha=0.65, zorder=3))
ax.scatter(px, py, s=42, color=(0.85, 0.9, 1.0), zorder=4, edgecolors="none")

# ---- accent stripe ----
ax.add_patch(plt.Rectangle((0.06, 0.545), 0.14, 0.012, color=(0.40, 0.78, 0.95),
                           transform=ax.transAxes, zorder=5))

# ---- text ----
ax.text(0.06, 0.86, "RUNG II  ·  hep-th  ·  modular library",
        color=(0.55, 0.72, 0.95), fontsize=15, fontweight="bold",
        family="monospace", transform=ax.transAxes)

ax.text(0.06, 0.70, "Polylogarithms &",
        color="white", fontsize=45, fontweight="bold", transform=ax.transAxes)
ax.text(0.06, 0.605, "Iterated Propagation",
        color="white", fontsize=45, fontweight="bold", transform=ax.transAxes)

ax.text(0.06, 0.45, "Transcendental Weight as Loop Order",
        color=(0.80, 0.85, 0.95), fontsize=23, style="italic", transform=ax.transAxes)

# key formula
ax.text(0.06, 0.30,
        r"$\mathrm{Li}_n(x)=\sum_{k\geq1}\dfrac{x^{k}}{k^{n}}\qquad"
        r"\mathcal{S}(\mathrm{Li}_2)=-(1-x)\otimes x$",
        color=(0.72, 0.80, 0.95), fontsize=19, transform=ax.transAxes)

ax.text(0.06, 0.12, "Matthew Long  ·  The YonedaAI Collaboration",
        color=(0.62, 0.68, 0.82), fontsize=15, transform=ax.transAxes)
ax.text(0.06, 0.065, "YonedaAI Research Collective  ·  Chicago, IL",
        color=(0.45, 0.52, 0.66), fontsize=13, transform=ax.transAxes)

fig.savefig("images/polylogarithms-iterated-propagation.png",
            dpi=DPI, facecolor=(0.02, 0.02, 0.05))
print("wrote images/polylogarithms-iterated-propagation.png")
