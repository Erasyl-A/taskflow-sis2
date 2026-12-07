# TaskFlow SIS 6

Copy this package into the existing `taskflow-sis2` repository, preserving the original SIS 4 inventory, roles, ansible.cfg, and playbooks/site.yml. Do not replace them. The new playbook imports site.yml and adds Docker deployment and HTTP tests. The target is the Ubuntu VM in the `taskflow` inventory group, not WSL.

## Quick demo on an existing Ubuntu VM
From WSL:
```bash
cd ~/taskflow-sis2/ansible
ansible taskflow -m ping
ansible-playbook playbooks/sis6.yml --syntax-check
bash rollout.sh
ansible-playbook playbooks/reset-sis6.yml -K
bash rollout.sh
```
Enter the VM user's sudo password when prompted. The reset removes only the stateless SIS5 container. It does not destroy the VM or delete the SIS2/3 configuration. If Docker is already installed from a different source, check package compatibility before installing docker.io.

## Full rebuild demonstration
Use a disposable Hyper-V VM, not a VM containing valuable data. In Windows PowerShell, use the existing OpenTofu configuration at C:\VMs\SIS5. Inspect `tofu plan -destroy` first. Only on an authorized, backed-up demo VM, use `tofu destroy` and `tofu apply`. The existing configuration provisions VM hardware; install Ubuntu Server and SSH from the ISO, set up the SSH key, update the inventory and port forwarding, and then run `bash rollout.sh` from WSL. A truly unattended bare-VM deployment would additionally require Ubuntu autoinstall and automatic SSH/inventory setup; those are not included in this package.

## Verification
The original SIS4 smoke role checks identities, permissions, dependencies, systemd and firewall configuration. The new playbook verifies both HTTP endpoints (8080 and 8081), expected container response and running containers. Save the actual PLAY RECAP and HTTP results. The package has not been executed against your VM.

## Repository
From the root, `git status`, `git add ansible/playbooks/sis6.yml ansible/playbooks/reset-sis6.yml ansible/rollout.sh ansible/README-SIS6.md`, `git commit -m "Prepare SIS6 final demo"`, `git push`. Add the presentation, report and existing OpenTofu configuration as well, excluding private keys, passwords, Terraform state and VM disks.
