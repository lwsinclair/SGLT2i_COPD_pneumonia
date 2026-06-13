# Jenner compatibility bundles

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project — an API and engine that runs
SAS code, with support for more than 200 SAS procedures. Each `tNNN_*`
subdirectory is a small, self-contained SAS bundle derived from a slice of
this repository's analytic code, so you can confirm it runs on Jenner exactly
as written.

Nothing here touches your own code; the bundles live entirely under
`jenner-check/`.

## What's in each bundle

```
tNNN_<name>/
├── script.sas      # the SAS under test (a slice of this repo's code)
├── autoexec.sas    # options applied before the script
├── expected.json   # the fields pinned from a known-good Jenner run
├── expected/       # human-readable snapshot of that run
│   ├── log.txt     # the SAS log
│   ├── output.txt  # the listing output
│   └── files.md    # links to any tables/plots produced (URLs expire)
└── meta.json       # which source file/lines the bundle came from
```

The `OUTCOME` library used by the original program isn't part of the repo, so
each bundle ships a small synthetic cohort of the same column shape inline via
`DATALINES`. The procedure code itself is unchanged from this repository.

## How to run it

From inside `jenner-check/`:

```bash
./run_jenner.sh --all                 # run every bundle
./run_jenner.sh t005_phreg_cox        # run a single bundle
./run_jenner.sh --list                # list the bundles
```

The script POSTs each `script.sas` to the Jenner API and checks the result
against the bundle's `expected.json`. Windows users can use `run_jenner.bat`.

You can also paste any `script.sas` into the hosted workspace at
[jenneranalytics.com](https://jenneranalytics.com).
