# A5 verification log

One row per check: **claim** (what the report says) → **route** (how you checked it) → **result** (match or mismatch, and the difference) → **cause** (why) → **action** (what you did or will do).

Routes, from weak to strong independence (the independence ladder): ask the same agent again < rerun the same prompt in a new session < a fresh session with a differently worded question < the raw rows in the CSV < a figure from another system or person (Controlling).

**Name:**

## 1. Key figures: tie-out to Controlling (lab, steps 2–3)

Match: K1 revenue within €1,000 and % change within 0.1 percentage points (4.3% vs. 4.4% is a match); K2 and K3 the same region or product group as Controlling's, growth within 0.1 percentage points.

| # | Claim (as in `report.md`, commit `a05-run`) | Route | Result | Cause | Action |
|:--|:--|:--|:--|:--|:--|
| 1 | K1: | Tie-out to Controlling | | | |
| 2 | K2: | Tie-out to Controlling | | | |
| 3 | K3: | Tie-out to Controlling | | | |

How the explanation in step 3 was proved (the rows or the arithmetic, in one or two sentences):

## 2. Report v2: key figures after your corrections (home)

| # | Claim (as in `report_v2.md`) | Route | Result |
|:--|:--|:--|:--|
| 1 | K1: | Tie-out to Controlling | |
| 2 | K2: | Tie-out to Controlling | |
| 3 | K3: | Tie-out to Controlling | |

## 3. Data problems found

One row per problem; add rows as needed. Effect = how much it changes a figure, in euros or percentage points.

| # | Problem | Evidence (rows, counts, sums) | Effect | Action (rule in v2, or ask Controlling) |
|:--|:--|:--|:--|:--|
| D1 | | | | |
| D2 | | | | |

## 4. One claim without a control total (home)

Pick a claim from your report that Controlling's summary does not cover (for example the growth of one customer segment). Check it by a second route.

| Claim | Route 1 | Route 2 | Result | How independent is route 2? (one sentence) |
|:--|:--|:--|:--|:--|
| | | | | |

## 5. Chart check (home)

| Chart | Bars start at zero? | Period in the title? | Unit on the axis? | Source line? | What you changed |
|:--|:--|:--|:--|:--|:--|
| | | | | | |

## 6. Causal-claim check (home)

| Sentence (from report v1 or your draft) | Why it is causal | Reworded as a descriptive statement or a hypothesis |
|:--|:--|:--|
| | | |
