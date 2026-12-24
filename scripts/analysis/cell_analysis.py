import re
import csv
from collections import Counter
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

# Find the mapped Verilog netlist
candidates = [
    "fifo_dma_netlist.v",
    "fifo_final.v",
    "final.v"
]

netlist = next((f for f in candidates if __import__("os").path.exists(f)), None)

if netlist is None:
    print("Mapped netlist not found.")
    print("Run: ls -lh *.v")
    raise SystemExit(1)

print("Analyzing:", netlist)

with open(netlist, "r", encoding="utf-8", errors="ignore") as f:
    text = f.read()

# Extract SKY130 standard-cell instances
pattern = r'^\s*(sky130_fd_sc_hd__[A-Za-z0-9_]+)\s+(_\d+_)\s*\('
instances = re.findall(pattern, text, re.MULTILINE)

if not instances:
    print("No matching SKY130 instances found.")
    print("Check whether the netlist uses SKY130 cell names.")
    raise SystemExit(1)

cell_counts = Counter(cell for cell, _ in instances)

print("\nSTANDARD-CELL SUMMARY")
print("-" * 40)
print("Netlist:", netlist)
print("Total matched instances:", len(instances))
print("Unique cell types:", len(cell_counts))
print("-" * 40)

for cell, count in cell_counts.most_common():
    print(f"{cell:45s} {count:5d}")

# Save complete CSV
with open("cell_distribution.csv", "w", newline="", encoding="utf-8") as f:
    writer = csv.writer(f)
    writer.writerow(["Standard Cell Type", "Instance Count"])
    for cell, count in cell_counts.most_common():
        writer.writerow([cell, count])

# Plot the 10 most common cell types
top_cells = cell_counts.most_common(10)
labels = [cell.replace("sky130_fd_sc_hd__", "") for cell, _ in top_cells]
values = [count for _, count in top_cells]

fig, ax = plt.subplots(figsize=(12, 6))
bars = ax.bar(labels, values)
ax.set_title("FIFO-Based DMA Controller: Top 10 Standard-Cell Types")
ax.set_xlabel("Standard-Cell Type")
ax.set_ylabel("Instance Count")
ax.bar_label(bars, padding=3)
ax.tick_params(axis="x", labelrotation=35)
ax.grid(axis="y", linestyle="--", alpha=0.3)
ax.set_axisbelow(True)
fig.tight_layout()
fig.savefig("cell_distribution.png", dpi=300, bbox_inches="tight")
plt.close(fig)

print("\nGenerated:")
print("  cell_distribution.csv")
print("  cell_distribution.png")
