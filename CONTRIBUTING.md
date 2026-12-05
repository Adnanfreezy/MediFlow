# Contributing
Keep main stable. After Phase 0 approval, start the module branch listed in [ownership](docs/architecture/MODULE_OWNERSHIP.md) from the agreed main revision. Each owner develops a vertical slice under their own account and explains its form, JS, PHP, SQL and response flow during the viva.

Agree shared contracts first. Request the steward and affected consumer's review for edits to shared paths. Keep module assets, tests and endpoints in their assigned paths. Coordinate migration ordering with the database owner. Rebase or merge main into a personal branch according to the team's agreed workflow. Resolve behavioral conflicts with both owners.

Use focused commits and a pull request describing intent, changed contracts, verification performed, outstanding checks and AI assistance. The peer reviewer exercises the acceptance cases with synthetic data. Record genuine results and identify the actual authors. The leader coordinates integration. Publishing, merging, releases and destructive operations require explicit authorization. Module READMEs serve as local issue briefs.
