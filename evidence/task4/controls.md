# Naming, tags, cost and network controls

- Naming: resource type, then project, team and environment (for example vm-parcelpoint-t22-lab).
- Tags: project, team and environment are set in infra/main.tf.
- Cost: Standard_B2ls_v2 VM and Standard_LRS disk. The VM is deallocated when idle.
- Network: the only inbound rule added allows SSH 22 from an approved IP. The app and monitoring tools listen on the VM only.
- Login: SSH key only, password login disabled.

## Resources and tags
```
Name                        Project      Team    Env
--------------------------  -----------  ------  -----
pip-parcelpoint-t22-lab     parcelpoint  t22     lab
nsg-parcelpoint-t22-lab     parcelpoint  t22     lab
vnet-parcelpoint-t22-lab    parcelpoint  t22     lab
nic-parcelpoint-t22-lab     parcelpoint  t22     lab
vm-parcelpoint-t22-lab      parcelpoint  t22     lab
osdisk-parcelpoint-t22-lab  parcelpoint  t22     lab
```
## Firewall rules
```
Name                Port    Access    Direction
------------------  ------  --------  -----------
allow-ssh-approved  22      Allow     Inbound
```
## Listening ports on the VM
```
LISTEN 0      4096       127.0.0.1:9090      0.0.0.0:*          
LISTEN 0      4096       127.0.0.1:9100      0.0.0.0:*          
LISTEN 0      4096       127.0.0.1:9115      0.0.0.0:*          
LISTEN 0      4096       127.0.0.1:3000      0.0.0.0:*          
LISTEN 0      511        127.0.0.1:80        0.0.0.0:*          
LISTEN 0      4096         0.0.0.0:22        0.0.0.0:*          
LISTEN 0      4096            [::]:22           [::]:*          
```
