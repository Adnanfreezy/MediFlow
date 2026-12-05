# Synthetic demonstration fixtures
Seed OPD, LAB and PHARM with default durations 10, 15 and 5 minutes and busy thresholds 3, 2 and 2. Seed one receptionist, one OPD doctor, one admin, separate LAB/PHARM staff, two linked patient accounts, one unlinked walk-in and one inactive user. Use fictional labels and example.invalid addresses. Generate local password hashes at installation and document demo-only access outside production configuration.

Use a fixed Asia/Colombo test day. Example timeline: visit A enters OPD at 09:00, called 09:05, starts 09:06, ends 09:16, closes and receives rating 4. Visit B enters at 09:02 and remains waiting. At 09:10 expect two active visits, one waiting, one serving and a five-minute mean observed wait. At 09:20 expect one completion and one feedback record.

Additional independent fixtures: LAB then PHARM, LAB then OPD return, closed destination, skipped/requeued token, concurrent next calls, retry of registration, cross-patient pass lookup, midnight crossover, date with zero completions and empty feedback. Use stable references in tests, store timestamps in UTC and reset only disposable databases. Seed files and accounts are proposed.
