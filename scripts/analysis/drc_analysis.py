import os
import xml.etree.ElementTree as ET
from collections import Counter
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

root = ET.parse("drc_report.rpt").getroot()
rules = Counter()

for item in root.iter("item"):
    category = item.findtext("category", default="Unknown")
    category = category.strip().strip("'\"")
    multiplicity = int(item.findtext("multiplicity", default="1"))
    rules[category] += multiplicity

if not rules:
    print("ERROR: No DRC violations found.")
    raise SystemExit(1)

total = sum(rules.values())

print("\nDRC VIOLATION SUMMARY")
print("-" * 35)
for rule, count in rules.most_common():
    print(f"{rule:12s}: {count:3d} ({count / total * 100:.2f}%)")
print("-" * 35)
print(f"TOTAL       : {total}")

with open("drc_summary.csv", "w", encoding="utf-8") as f:
    f.write("Design Rule,Violation Count,Percentage\n")
    for rule, count in rules.most_common():
        f.write(f"{rule},{count},{count / total * 100:.2f}%\n")

fig, ax = plt.subplots(figsize=(10, 5.5))
labels = list(rules.keys())
values = list(rules.values())

bars = ax.bar(labels, values)
ax.set_title("FIFO-Based DMA Controller: DRC Violation Distribution")
ax.set_xlabel("Design Rule")
ax.set_ylabel("Violation Count")
ax.bar_label(bars, padding=3)
ax.set_ylim(0, max(values) * 1.2)
ax.grid(axis="y", linestyle="--", alpha=0.3)
ax.set_axisbelow(True)
fig.tight_layout()

output = os.path.expanduser("~/drc_analysis.png")
fig.savefig(output, dpi=300, bbox_inches="tight")
plt.close(fig)

print(f"\nChart saved to: {output}")
print("CSV saved to: drc_summary.csv")
