# Push to GitHub

```bash
cd AICS204_Submission
git init
git add .
git commit -m "AICS-204 practical laboratory submission (AICS204-CASE01)"
gh repo create aics204-forensics --private --source=. --push
```

Then paste the repository URL into the report cover and `README.md`.

Before pushing, confirm:
- No `~/.ssh` keys, passwords, tokens, or personal data.
- `FINAL_ACTIONS.md` items are done.
- `AICS204_Forensic_Report.pdf` has the student name and repo URL.
