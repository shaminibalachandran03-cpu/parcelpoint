# ParcelPoint
A campus mailroom portal to register parcels, assign pickup zones and record collections.
Records stay in the browser only. Use fictional labels.

## Requirements
Git, Python 3 and Node.js 20 or later. No npm packages are needed.

## Run locally
    git clone https://github.com/shaminibalachandran03-cpu/parcelpoint.git
    cd parcelpoint
    python3 -m http.server 8000 --bind 127.0.0.1 --directory site
Open http://localhost:8000. On Windows use `py` instead of `python3`.
Stop the server with Ctrl+C.

## Test
    node --test tests/parcels.test.js
All 6 version 1 tests should pass. With the server running, in a second terminal:

    curl -f http://localhost:8000/health.json
    curl -f http://localhost:8000/version.json

## Browser checks
1. Reset demo: 6 total, 4 awaiting, 2 collected.
2. Zone B and search "Document": P103 and P104.
3. Register a parcel in Zone A and refresh: it stays.
4. Collect it, then undo: the counts change and return.
5. A full zone and a blank label are rejected.

## Folders
| Folder | Contents |
|---|---|
| site/ | Application |
| tests/ | Automated tests |
| infra/ | Terraform |
| scripts/ | VM setup, monitoring setup, deploy |
| monitoring/ | Prometheus, alerts, Grafana dashboard |
| evidence/ | Proof of work |
| .github/workflows/ | CI pipeline |

## Branch workflow
main is protected. Work on a feature branch, open a pull request, wait for checks, then merge.

## Status
Done: CI and packaging, VM creation with Terraform, monitoring.
Pending: remote state, pipeline deployment, version 2 release, rollback test.
