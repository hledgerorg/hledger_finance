# hledger finance repo

In this repo we keep a ledger and reports of the hledger project's finances, for clarity and dogfooding.\
See also the hledger.org [Finance](https://hledger.org/FINANCE.html) page.
(If you're looking for the main hledger code repo, see <https://github.com/hledgerorg/hledger>.)

In this directory:

- `Justfile`          - maintenance and reporting scripts. Run `just` to see help.
- `hledger.conf`      - local hledger config
- `main.journal`      - top-level journal file
- `accounts.journal`  - account declarations
- `oc.csv`            - all hledger open collective transactions, exported as CSV
- `oc.csv.rules`      - rules for converting the above (copy of examples/csv/other/opencollective/opencollective-legacy.rules, keep synced)
- `oc.journal`        - journal file generated from oc.csv
- `other.journal`     - other transactions, manually recorded
- `rates.journal`     - rates for billable work
- `README.md`         - this readme. Hand-maintained content plus hledger-generated reports.

To regenerate the reports:

- `just csv` (View Open Collective transactions with no filters, <https://opencollective.com/hledger/transactions?kind=ALL>)
  - click Export CSV
  - Selected export set: Legacy Platform Default (Pre-2024)
  - Use field IDs as column headers instead of field names: on
  - Export taxes and payment processor fees as columns: on
  - click Export CSV
  - wait for it to complete / close the dialog / find <https://opencollective.com/dashboard/hledger/exports>
  - click download on latest (opens in browser)
  - save as data/oc.csv
- `just process`
- `just reports oc-budget`, check final balance agrees with OC Today's Balance
- `just push` (to <https://github.com/hledgerorg/hledger_finance>)

## Reports

<!-- REPORTS: (don't edit below) -->

### Revenues & Expenses This Year



<link rel="stylesheet" href="hledger.css">
<table>
<tr><th class="account border-right-double">account</th><td class="account">revenues:sponsors</td><td class="account">expenses:fees</td><td class="account">expenses:bounties</td><td class="account">expenses:reviewing</td><td class="account border-left-double"><b>Total:</b></td></tr>
<tr><th class="amount border-right-double">2026-01</th><td align="right" class="amount"><span class="amount">164.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-26.98 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">137.02 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2026-02</th><td align="right" class="amount"><span class="amount">46.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-10.81 USD</span></td><td align="right" class="amount negative"><span class="amount">-50.00 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal negative border-left-double"><b><span class="amount">-14.81 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2026-03</th><td align="right" class="amount"><span class="amount">39.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-9.41 USD</span></td><td align="right" class="amount negative"><span class="amount">-150.00 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal negative border-left-double"><b><span class="amount">-120.41 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2026-04</th><td align="right" class="amount"><span class="amount">39.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-9.84 USD</span></td><td align="right" class="amount negative"><span class="amount">-1099.84 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal negative border-left-double"><b><span class="amount">-1070.68 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2026-05</th><td align="right" class="amount"><span class="amount">29.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-7.52 USD</span></td><td align="right" class="amount negative"><span class="amount">-20.00 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">1.48 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2026-06</th><td align="right" class="amount"><span class="amount">29.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-7.12 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">21.88 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2026-07</th><td align="right" class="amount"><span class="amount">27.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-13.58 USD</span></td><td align="right" class="amount negative"><span class="amount">-450.00 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal negative border-left-double"><b><span class="amount">-436.58 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2026-08</th><td align="right" class="amount"><span class="amount">27.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-6.58 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount negative"><span class="amount">-225.00 USD</span></td><td align="right" class="amount coltotal negative border-left-double"><b><span class="amount">-204.58 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2026-09</th><td align="right" class="amount"><span class="amount">27.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-7.46 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount negative"><span class="amount">-662.50 USD</span></td><td align="right" class="amount coltotal negative border-left-double"><b><span class="amount">-642.96 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2026-10</th><td align="right" class="amount"><span class="amount">27.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-6.33 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">20.67 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2026-11</th><td align="right" class="amount"><span class="amount">22.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-6.51 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount negative"><span class="amount">-1500.00 USD</span></td><td align="right" class="amount coltotal negative border-left-double"><b><span class="amount">-1484.51 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2026-12</th><td align="right" class="amount"><span class="amount">18.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-5.92 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount negative"><span class="amount">-543.30 USD</span></td><td align="right" class="amount coltotal negative border-left-double"><b><span class="amount">-531.22 USD</span></b></td></tr>
<tr><th class="amount rowtotal border-right-double">total</th><td align="right" class="amount rowtotal"><span class="amount">494.00 USD</span></td><td align="right" class="amount rowtotal negative"><span class="amount">-118.06 USD</span></td><td align="right" class="amount rowtotal negative"><span class="amount">-1769.84 USD</span></td><td align="right" class="amount rowtotal negative"><span class="amount">-2930.80 USD</span></td><td align="right" class="amount coltotal negative border-left-double"><b><span class="amount">-4324.70 USD</span></b></td></tr>
<tr><th class="amount rowaverage border-right-double">average</th><td align="right" class="amount rowaverage"><span class="amount">41.17 USD</span></td><td align="right" class="amount rowaverage negative"><span class="amount">-9.84 USD</span></td><td align="right" class="amount rowaverage negative"><span class="amount">-147.49 USD</span></td><td align="right" class="amount rowaverage negative"><span class="amount">-244.23 USD</span></td><td align="right" class="amount colaverage negative border-left-double"><b><span class="amount">-360.39 USD</span></b></td></tr>
</table>

### Revenues & Expenses by Year



<link rel="stylesheet" href="hledger.css">
<table>
<tr><th class="account border-right-double">account</th><td class="account">revenues:sponsors</td><td class="account">expenses:misc</td><td class="account">expenses:bounties</td><td class="account">expenses:fees</td><td class="account">expenses:reviewing</td><td class="account border-left-double"><b>Total:</b></td></tr>
<tr><th class="amount border-right-double">2017</th><td align="right" class="amount"><span class="amount">120.00 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount negative"><span class="amount">-19.08 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">100.92 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2018</th><td align="right" class="amount"><span class="amount">225.00 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount negative"><span class="amount">-34.93 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">190.07 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2019</th><td align="right" class="amount"><span class="amount">105.00 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount negative"><span class="amount">-23.33 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">81.67 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2020</th><td align="right" class="amount"><span class="amount">1254.38 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount negative"><span class="amount">-189.81 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">1064.57 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2021</th><td align="right" class="amount"><span class="amount">4721.00 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount negative"><span class="amount">-760.01 USD</span></td><td align="right" class="amount negative"><span class="amount">-708.34 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">3252.65 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2022</th><td align="right" class="amount"><span class="amount">3744.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-578.12 USD</span></td><td align="right" class="amount negative"><span class="amount">-400.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-592.10 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">2173.78 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2023</th><td align="right" class="amount"><span class="amount">1868.00 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount negative"><span class="amount">-962.00 USD</span></td><td align="right" class="amount negative"><span class="amount">-303.93 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">602.07 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2024</th><td align="right" class="amount"><span class="amount">1277.00 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount negative"><span class="amount">-1198.14 USD</span></td><td align="right" class="amount negative"><span class="amount">-171.89 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal negative border-left-double"><b><span class="amount">-93.03 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2025</th><td align="right" class="amount"><span class="amount">1779.00 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount negative"><span class="amount">-1681.91 USD</span></td><td align="right" class="amount negative"><span class="amount">-298.08 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount coltotal negative border-left-double"><b><span class="amount">-200.99 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2026</th><td align="right" class="amount"><span class="amount">494.00 USD</span></td><td align="right" class="amount"><span class="amount">0</span></td><td align="right" class="amount negative"><span class="amount">-1769.84 USD</span></td><td align="right" class="amount negative"><span class="amount">-118.06 USD</span></td><td align="right" class="amount negative"><span class="amount">-2930.80 USD</span></td><td align="right" class="amount coltotal negative border-left-double"><b><span class="amount">-4324.70 USD</span></b></td></tr>
<tr><th class="amount rowtotal border-right-double">total</th><td align="right" class="amount rowtotal"><span class="amount">15587.38 USD</span></td><td align="right" class="amount rowtotal negative"><span class="amount">-578.12 USD</span></td><td align="right" class="amount rowtotal negative"><span class="amount">-6771.90 USD</span></td><td align="right" class="amount rowtotal negative"><span class="amount">-2459.55 USD</span></td><td align="right" class="amount rowtotal negative"><span class="amount">-2930.80 USD</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">2847.01 USD</span></b></td></tr>
</table>

### Assets & Liabilities By Year



<link rel="stylesheet" href="hledger.css">
<table>
<tr><th class="account border-right-double">account</th><td class="account">assets:opencollective</td><td class="account border-left-double"><b>Total:</b></td></tr>
<tr><th class="amount border-right-double">2017</th><td align="right" class="amount"><span class="amount">100.92 USD</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">100.92 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2018</th><td align="right" class="amount"><span class="amount">290.99 USD</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">290.99 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2019</th><td align="right" class="amount"><span class="amount">372.66 USD</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">372.66 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2020</th><td align="right" class="amount"><span class="amount">1437.23 USD</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">1437.23 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2021</th><td align="right" class="amount"><span class="amount">4689.88 USD</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">4689.88 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2022</th><td align="right" class="amount"><span class="amount">6863.66 USD</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">6863.66 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2023</th><td align="right" class="amount"><span class="amount">7465.73 USD</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">7465.73 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2024</th><td align="right" class="amount"><span class="amount">7372.70 USD</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">7372.70 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2025</th><td align="right" class="amount"><span class="amount">7171.71 USD</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">7171.71 USD</span></b></td></tr>
<tr><th class="amount border-right-double">2026</th><td align="right" class="amount"><span class="amount">2842.02 USD</span></td><td align="right" class="amount coltotal border-left-double"><b><span class="amount">2842.02 USD</span></b></td></tr>
</table>
