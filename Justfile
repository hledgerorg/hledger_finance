#rg := 'rg -IN --sort=path'

sed := 'gsed -E'
hledger := 'hledger -n'
hledgerc := 'hledger -f main.journal'
downloads := '/Users/simon/Downloads'
occsvsrc := downloads / 'hledgers-transactions*.csv'
csv := 'data/oc.csv'
checks := 'accounts commodities balanced ordereddates'
open := 'open'

# Make constants and recipe arguments available as environment variables.
# (But {{ VAR }} handles multi-word values better.)

set export := true

# By default, list this justfile's commands, optionally filtered by case-insensitive REGEX
@_help *REGEX:
    if [[ '{{ REGEX }}' =~ '' ]]; then just -ul; else just -ul --color=always | rg -i '{{ REGEX }}'; true; fi

alias h := _help

# Check this justfile for errors and non-standard format
@_chk:
    just --fmt --unstable --check

alias chk := _chk

# If this justfile is error free but in non-standard format, reformat it
@_fmt:
    just -q chk || just -q --fmt --unstable

alias fmt := _fmt

################################################################################
# maintenance

# Report monthly hours and billable amounts for review work.
@review: _review-hours _review-amts

# Report monthly hours of review work.
@_review-hours *ARGS:
    hledger --conf hledger.conf review-hours {{ ARGS }}

# Report billable amounts for review work.
_review-amts *ARGS:
    hledger --conf hledger.conf review-billable {{ ARGS }}

# Open the opencollective page, for invoicing.
@oc:
    $open 'https://opencollective.com/hledger'

# Open the opencollective expenses page, for approving.
@oc-expenses:
    $open 'https://opencollective.com/hledger/expenses'

# Open the opencollective page, budget section.
@oc-budget:
    $open 'https://opencollective.com/hledger#category-BUDGET'

# Show hledger finance reports
@reports:
    hledger reports

# Open the opencollective transactions page for downloading csv
@csv:
    $open 'https://opencollective.com/hledger/transactions?kind=ALL'
    echo "Export CSV, Legacy format, find at https://opencollective.com/dashboard/hledger/exports, save as $PWD/$csv"

# # Moved the downloaded csv here, if any.
# All of the above. except opening the csv page.
@process:
    just update commit reports oc-budget

# Regenerate and check journals, update readme reports
@update: _journal _accounts _check _readme

# Commit all that's committable
@commit:
    -git commit -m "oc csv"   -- data/oc.csv
    -git commit -m "journals" -- *.journal
    -git commit -m "reports"  -- README.md

# Publish latest commits
@push:
    git push

################################################################################
# steps

# Regenerate OC journal from OC csv
@_journal:
    ($hledger -f $csv --rules oc.csv.rules print -x --round=soft >.oc.journal && mv .oc.journal oc.journal) \
    || (rm -f .oc.journal; false)

# Declare any new accounts found, preserving existing declaration order
@_accounts:
    ((cat accounts.journal; $hledgerc accounts --undeclared --directives) >.accounts.journal && mv .accounts.journal accounts.journal) \
    || (rm -f .accounts.journal; false)

# Check the journal for problems
@_check:
    printf "checking journal.. "
    $hledgerc check $checks && echo "all ok ✅"

# Update reports in README.md
@_readme:
    $sed '/<!-- REPORTS:/q' README.md >.README.md
    hledger ytdrx -Ohtml >>.README.md
    hledger yrx -Ohtml >>.README.md
    hledger yal -Ohtml >>.README.md
    $sed -z 's/(<link[^>]+>)*<style>[^>]+>(<link[^>]+>)*/\n\n/g' <.README.md >README.md  # XXX remove HTML reports' CSS (handling hledger version variations)
    rm -f .README.md

# Preview the rendered readme
@_readme-preview:
    pandoc README.md -o .README.html && $open .README.html

################################################################################
# liberapay

# Open sm's liberapay ledger
@li-ledger:
    $open https://liberapay.com/simonmichael/ledger

# Open liberapay receiving page for sm
@li-rx-sm:
    $open https://liberapay.com/simonmichael/receiving

# Open liberapay receiving page for hledger
@li-rx-hledger:
    $open https://liberapay.com/hledger/receiving

# Download liberapay patrons as csv
@li-csv: _li-pub _li-active _li-all

# Download liberapay public active patrons
@_li-pub:
    wget -O data/liberapay-public-active-patrons-simonmichael-`date -I`.csv https://liberapay.com/simonmichael/patrons/public.csv

# Download liberapay active patrons
@_li-active:
    $open 'https://liberapay.com/simonmichael/patrons/export.csv?scope=active'
    read -p 'After successful download, press enter: '
    mv $downloads/liberapay-active-patrons-simonmichael-*.csv data

# Download liberapay patrons from last 10 years
@_li-all:
    $open 'https://liberapay.com/simonmichael/patrons/export.csv?scope=all'
    read -p 'After successful download, press enter: '
    mv $downloads/liberapay-patrons-simonmichael-*.csv data

