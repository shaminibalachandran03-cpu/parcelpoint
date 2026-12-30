# ParcelPoint — Campus Parcel Collection Desk (v1.0.0)

Static HTML, CSS and JavaScript demo. No backend, real addresses, npm install or Docker required. Browser-local storage is not a shared parcel system. Node.js 20+ and Python 3 recommended.

## Run locally
Extract this folder and open CMD or PowerShell in its root.
```bat
py -m http.server 8000 --bind 127.0.0.1 --directory site
```
If py is unavailable use python; Linux/macOS use python3. Open http://localhost:8000/. Stop server with Ctrl+C. Do not double-click index.html (version JSON uses HTTP).
In a second terminal:
```bat
node --test tests/parcels.test.js
curl.exe -f http://localhost:8000/health.json
curl.exe -f http://localhost:8000/version.json
```
On Linux/macOS use curl.

## Initial acceptance
Reset demo if there is existing browser data. Dashboard: six records, four awaiting, two collected. Zone B and search Document shows P103 and P104. Clear filters. Register "Notebook box" in Zone A, Box: P107, totals 7/5/2. Refresh preserves it. Collect P107: 7/4/3; undo: 7/5/2; reset: 6/4/2. Zone A capacity is four; two awaiting parcels initially occupy it. Add two more then the third addition is rejected; collect frees a space, and undo is blocked if full. Zone B and C hold three each. Six tests pass. The health JSON shows static service reachability, not server-side business health.

## GitHub Actions workflow inputs
Only site/ is deployable. Tests and README remain in the repository. Stamp release version and unique build/commit ID in the staged version.json, ZIP with index.html at root, compute SHA-256 and publish Actions artifact. Preserve exact ZIP for deployment and rollback. Students author Terraform, AzureRM remote backend, CI/CD workflow, deployment and Grafana monitoring. The v2 occupancy dashboard and collection filter are deliberately absent; see the assignment for the change request.

## Run locally
    python3 -m http.server 8000 --bind 127.0.0.1 --directory site
    node --test tests/parcels.test.js

## Pipeline
Pull requests and pushes to main run validation (files, syntax, tests, Terraform checks).
The package job builds a versioned ZIP with a SHA-256 checksum.

## Infrastructure
Terraform code is in infra/. The VM was first created from the cloud PC with local state.
Pending: remote state, VM managed identity and pipeline deployment.

## Monitoring
    bash scripts/setup-monitoring.sh <VM-IP>
    ssh -i <key> -N -L 3001:127.0.0.1:3000 azureadmin@<VM-IP>
Grafana dashboard: monitoring/dashboard.json. Alert rules: monitoring/alerts.yml.

## Recovery
scripts/deploy.sh restores the previous release if verification fails (not yet tested on the VM).

## Failed-test demonstration
Pull request #8 shows a failing test blocking packaging and merge.

## Cleanup
    az vm deallocate -g <resource-group> -n <vm-name>
After the trainer's review, destroy resources with Terraform.
