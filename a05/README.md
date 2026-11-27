# A5 · Management report + verification log

**Due: Friday, 4 December 2026, 12:00.** Weight: 5%. No late submissions; extensions only if requested before the deadline.
Full brief and rubric: <https://www.gen-ai.startupengineer.io/sessions/05_data_reports_multimodal/session.html>

You work in Sales Operations at Nordhafen Industriebedarf GmbH (fictional). The managing director, Dr. Helene Marquardt, needs a one-page sales report for the advisory-board meeting on 10 December (`tasks/brief.md`). The agent turns the sales export into a script, two charts and a report. Your job is to check the three numbers the board will look at first. A real check reaches the same answer by a different route: you compare the agent's figures with Controlling's month-end summary, which comes from another system and another person.

Tie-out: comparing your figure with a control total, a figure that another system or person produced for the same period.

## The three key figures

Every report starts with the same three figures, so reports are comparable:

- **K1** Net revenue Jan–Oct 2026 in EUR, and the change versus Jan–Oct 2025 in %.
- **K2** The region with the highest growth (Jan–Oct 2026 vs. Jan–Oct 2025), with its growth in %.
- **K3** The product group with the highest growth over the same period, with its growth in %.

## What is in the folder

| Path | What it is | Who edits it |
|:--|:--|:--|
| `tasks/` | The brief, the sales export (`sales_export.csv`), its data dictionary, and a small price list for the warm-up | Nobody. Read-only for you and the agent |
| `check/controlling_summary.md` | Controlling's figures for the tie-out | Nobody. Do not show it to the agent in step 1 |
| `output/` | The agent's script, charts and report | The agent (you approve each edit) |
| `verification_log.md` | Your checks: claim, route, result, cause, action | You |
| `REFLECTION.md` | Reflection, cost, AI-use log | You |
| `tools/setup.sh` | Installs Python with pandas and matplotlib in your Codespace | Nobody |

Start OpenCode from the repository root. **Fresh session** means: quit OpenCode (`/exit`), then start it again with `opencode`.

**Commits.** Use exactly these quote-free messages: `a05-start`, `a05-run`, `a05-check`, `a05-final`.

## Hands-on 1 (block 1): fetch the folder and install Python

In the terminal:

```bash
bash tools/check-setup.sh --usage
bash tools/get-assignment.sh a05
bash a05/tools/setup.sh
git add a05
git commit -m a05-start
```

`setup.sh` takes one to two minutes. Its last line must be `Python ready`. Write the spend from the first command into `a05/REFLECTION.md` §3 (*Spend before A5*).

## Hands-on 2 (block 1): a warm-up with a small file

Start OpenCode fresh from the repository root and send:

```text
Which five products in a05/tasks/warmup/price_list.csv had the largest price increase in percent from 2025 to 2026? Write a Python script a05/output/warmup.py, run it, and show your arithmetic.
```

Allow the edit and the command when OpenCode asks. Then open `a05/output/warmup.py` and find the line that computes the percentage. Which number does it divide by? Would the top five change if you ranked by euros instead of percent? That is where an analytic choice sits in a script: in one line.

## Lab

### Step 1 · Run (15 min)

Fresh session (`/exit`, then `opencode`). Paste this as one paragraph:

```text
Read a05/tasks/brief.md and a05/tasks/data_dictionary.md, then answer the brief from a05/tasks/sales_export.csv. Use only the files in a05/tasks/. Write one Python script, a05/output/analysis.py, that does every calculation and saves two charts as PNG files in a05/output/, and run it. Then write a05/output/report.md for the managing director: the three key figures first, then a table by region, a table by product group, the two charts, findings, data issues (what you noticed and what you did about each), and a recommendation. Give K1 in full euros and every growth rate with one decimal. Do not change anything in a05/tasks/. Show your arithmetic.
```

Allow the edits and commands when OpenCode asks. Open `a05/output/report.md` in the preview with Ctrl+Shift+V (Mac: Cmd+Shift+V) and look at the two charts. Then, **before you check anything**, commit the report as the agent wrote it. Open a second terminal (+ in the terminal panel) and run:

```bash
git add a05
git commit -m a05-run
```

### Step 2 · Tie out (20 min)

Open `a05/check/controlling_summary.md`. For K1, K2 and K3, fill in rows 1–3 of `a05/verification_log.md`:

- **claim:** the figure exactly as it stands in `report.md`;
- **route:** tie-out to Controlling;
- **result:** match or mismatch, and the difference.

Match: K1 revenue within €1,000 and % change within 0.1 percentage points (4.3% vs. 4.4% is a match); K2 and K3 the same region or product group as Controlling's, growth within 0.1 percentage points.

### Step 3 · Explain one mismatch, then commit (25 min)

Pick one mismatch. Start a fresh session and paste this prompt:

```text
The key figure <K1, K2 or K3> in a05/output/report.md does not match Controlling's figure in a05/check/controlling_summary.md. Read the data issues section of a05/output/report.md first, then use a05/tasks/sales_export.csv, a05/tasks/data_dictionary.md and a05/output/analysis.py to find what explains the difference. Compute what the figure would be after correcting for that cause. Do not change any file. Show the rows or the arithmetic that prove it.
```

Replace `<K1, K2 or K3>` with one key figure, brackets included. The agent will ask for several permissions to read and run: allow them.

Your explanation counts when the figure, corrected for that cause, matches Controlling, or when it closes part of the gap and you state what is left over. Easiest start: K2 or K3. Write the cause and the action into the log: "correct in v2 with the rule …" or "ask Controlling". No mismatch at all? Then log, for one key figure, which lines of `analysis.py` made it right and how you know.

Commit and push, even if the log is not finished. Open a second terminal (+ in the terminal panel) and run:

```bash
git add a05
git commit -m a05-check
git push
```

## After the lab (at home)

1. Correct the analysis with stated rules (in a fresh session; you decide each rule, the agent writes the code), regenerate the charts and write report v2.
2. Complete the verification log and the reflection.
3. Commit and push. Open a second terminal (+ in the terminal panel) and run:

```bash
git add a05
git commit -m a05-final
git push
```

Plan about 2 hours.

## Deliverables (final commit before the deadline)

1. **Report v2** (`output/report_v2.md`, one page plus two tables and two charts): the three key figures, correct and reconciled with Controlling; findings in descriptive language; a *Data issues* section (each problem, its effect in euros, what you did, what Controlling should confirm); a recommendation phrased as a hypothesis with a next step; this footer line: `Prepared with AI assistance (OpenCode, <model>); key figures reconciled with Controlling's summary of 5 Nov 2026.`
2. **Script** (`output/analysis.py`): one script that produces every number and both charts in report v2 from `tasks/sales_export.csv`. Each correction is a rule in a comment that would also work on next month's export, not a list of row numbers. Your lab report v1 stays in the history (commit `a05-run`).
3. **Charts** (`output/*.png`): bars start at zero, "Jan–Oct" in the title, the unit on the axis, a source line.
4. **Verification log** (`verification_log.md`, one row per check: claim → route → result → cause → action): K1–K3 completed; one row per data problem you found (evidence, effect, action); one claim without a control total checked by a second route, with one sentence on how independent that route is; one chart check; one causal-claim check.
5. **Reflection** (`REFLECTION.md`, max. half a page): which check caught what, which route you would trust at work, one rule you would add to your `AGENTS.md` for data tasks, spend before and after, AI-use log. Would the EU AI Act (Art. 50) require your disclosure footer? Answer in one or two sentences.

You get credit for figures you verified, not for the number of prompts.

## Cost

About $0.10 for the lab and $0.20–0.40 for the whole assignment on Haiku 5.5. A fresh session for every task keeps the context, and the cost, small. Check your spend with `bash tools/check-setup.sh --usage`.

## If something goes wrong

| Problem | What to do |
|:--|:--|
| `setup.sh` fails | Run it once more. Still failing: post on the stuck board in the Teams channel (or raise your hand); watch a partner's step 1 and do steps 2–3 on the partner's committed report; finish step 1 at home. |
| `get-assignment.sh`: the template has no folder `a05/` yet | Wait a minute and retry. If it persists, copy a classmate's `a05/` from GitHub. |
| The agent writes no script or does not run it | Send: `Save every calculation in a05/output/analysis.py and run it with python3.` |
| `ModuleNotFoundError: No module named 'pandas'` | `setup.sh` did not finish. Open a second terminal (**+** in the terminal panel), run `bash a05/tools/setup.sh` again, then ask the agent to run the script again. |
| The report lacks the three key figures | Send: `Add the three key figures from a05/tasks/brief.md at the top of report.md.` |
| The agent opened `a05/check/` in step 1 | Note it in the log and do the tie-out anyway. If the report now matches, log which figures and why. |
| OpenCode key problem or Haiku errors | Retry once. Then switch the model with `/models` to `openrouter/openai/gpt-5-nano` and note it in the log. Diagnosis: `bash tools/check-setup.sh`. |
| No time for step 3 | Commit and push what you have (`a05-check`) and finish at home; it is part of A5 anyway. |

## How to submit

As in A4: push your final commit, copy the commit URL from your repository's **History** on GitHub (`https://github.com/<your-username>/gen-ai-workbench/commit/<hash>`), and in **MS Teams → Assignments → A5** add it as a link plus a second link with your repository URL, then click **Turn in**.

## Rules

- Never write your API key into any file. A key in your git history costs 10 points.
- Every submission includes the AI-use log (`REFLECTION.md`); a missing log costs 10 points.
- Synthetic data only. Real or confidential data costs 10 points.
