# Test run on MADE-UP answers. The effects below are assumptions, not findings.
import numpy as np, csv
rng = np.random.default_rng(2026)
cells = list(csv.DictReader(open("experiment/design.csv")))
n = 600
rows = []
for c in rng.integers(0, 6, n):
    d = cells[c]
    fair = 5 - 0.8*(d["offer"] != "same_price") + 0.6*(d["offer"] == "discount_reason") - 0.2*(d["setter"] == "agent") + rng.normal(0, 1.2)
    rows.append((d["offer"], d["setter"], min(max(round(fair), 1), 7)))
for offer in ["same_price", "discount_no_reason", "discount_reason"]:
    for setter in ["owner", "agent"]:
        v = [r[2] for r in rows if r[0] == offer and r[1] == setter]
        print(offer, setter, len(v), round(sum(v)/len(v), 2))
