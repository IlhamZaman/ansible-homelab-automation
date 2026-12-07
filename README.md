# Ansible Homelab Automation 

Installed using `pipx`, I use Ansible to automate the management of my Hypervisor, TrueNAS, Linux virtual machines, and Linux containers. It handles tasks such as backing up important configuration files, updating systems, checking service health, determining whether a reboot is needed, and safely rebooting systems during maintenance.

## Architecture

- Hypervisor: Proxmox Virtual Environment 
- Control Node: AlmaLinux 10 Management VM
- Managed Services:
  - Proxmox VE Hypervisor
  - Monitoring LXC
  - Management VM (AlmaLinux 10.3)
  - Cloudflare Gateway VM (Ubuntu Server 26.04)
  - Hermes Agent VM (Ubuntu Server 26.04)
  - TrueNAS SCALE
  - Jellyfin K3s cluster (three Debian 13.4 nodes: main, failover, and control plane)
  - Immich VM (Debian 13.4)
  - Personal Minecraft Server VMs (Debian 13.4)
  - Technitium DNS VM (openSUSE Leap)
  - Uptime Kuma / Homepage VM (Fedora Workstation 44)
  - Gitea VM (Rocky Linux 9.9)
- Network: Private homelab LAN with no public SSH exposure
- Remote Access: Local SSH access through SSH keys only
- SSH Verification: Strict SSH host-key checking using a dedicated Ansible `known_hosts` file

## Inventory Groups

| Group | Purpose |
|---|---|
| `proxmox_hosts` | Proxmox VE Hypervisor |
| `management_vm` | AlmaLinux Management VM running Ansible and Terraform |
| `truenas_servers` | TrueNAS SCALE VM |
| `ubuntu_servers` | Ubuntu-based services such as Nginx and `cloudflared` |
| `hermes_servers` | Ubuntu-based Hermes Agent VM |
| `debian_servers` | Debian-based services such as the three Jellyfin K3s nodes, Immich, and Minecraft |
| `monitoring_servers` | Debian LXC running Prometheus, Grafana, and monitoring exporters |
| `redhat_servers` | Red Hat-family services such as Uptime Kuma, Homepage, and Gitea |
| `opensuse_servers` | openSUSE-based services such as Technitium DNS |
| `linux_servers` | Combined Ubuntu, Debian, Red Hat-family, and openSUSE systems |
| `linux_maintenance_targets` | Linux systems, Proxmox, Monitoring LXC, and Management VM |
| `maintenance_targets` | All systems included in the maintenance workflow |

## Playbooks

| Playbook | What it does | Homelab use case |
|---|---|---|
| `baseline-packages.yml` | Installs basic tools on managed Linux systems | Helps with quickly preparing and replicating systems |
| `install-qemu-agent.yml` | Installs and starts the QEMU Guest Agent on managed Linux VMs | Allows for better VM monitoring and management through Proxmox |
| `install-ohmyzsh.yml` | Installs and configures ZSH with Oh My Zsh, Powerlevel10k (SSH and local profiles), and plugins using the files/ templates | Allows for better shell control and customizability |
| `health-check.yml` | Checks uptime, disk usage, memory usage, and failed services on managed Linux systems | Provides a quick health overview of VMs and LXCs |
| `truenas-health-check.yml` | Checks TrueNAS middleware readiness, version, and active alerts | Provides a quick TrueNAS health overview |
| `check-services.yml` | Checks the status of important services on managed systems | Verifies Proxmox, Nginx, Cloudflare Tunnel, Docker applications and their Compose dependencies, Jellyfin K3s and Longhorn, TrueNAS File Browser, Technitium DNS, Prometheus, Grafana, and exporters |
| `backup-configs.yml` | Backs up important configuration files from the Hypervisor, managed VMs, and LXCs | Keeps copies of SSH, hostname, fstab, service, Minecraft, and application configurations |
| `update-all.yml` | Runs the individual update playbooks for all managed systems | Keeps the Hypervisor, VMs, LXC, TrueNAS, and Management VM patched |
| `update-apt.yml` | Updates Ubuntu and Debian-based systems | Keeps Ubuntu, Debian, Hermes, and Monitoring systems patched |
| `update-redhat.yml` | Updates Red Hat-family systems | Keeps the Uptime Kuma / Homepage and Rocky Linux Gitea VMs patched |
| `update-opensuse.yml` | Updates openSUSE-based systems | Keeps the Technitium DNS VM patched |
| `update-management.yml` | Updates the AlmaLinux Management VM | Keeps the Ansible and Terraform control node patched |
| `update-proxmox.yml` | Updates the Proxmox VE Hypervisor | Keeps the Hypervisor patched |
| `update-truenas.yml` | Checks for and optionally installs TrueNAS updates | Keeps TrueNAS SCALE patched |
| `reboot-report.yml` | Checks uptime and reboot requirements after maintenance | Confirms which systems require a reboot |
| `reboot-proxmox.yml` | Reboots the Proxmox VE Hypervisor after confirmation | Used for controlled Hypervisor maintenance windows |
| `reboot-truenas.yml` | Reboots the TrueNAS SCALE VM after confirmation | Used for controlled TrueNAS maintenance windows |
| `reboot-vms.yml` | Reboots selected Linux VMs and the Monitoring LXC after confirmation | Used for controlled VM and LXC maintenance windows |
| `reboot-management.yml` | Reboots the AlmaLinux Management VM after confirmation | Used for controlled Management VM maintenance |
| `reboot-hermes.yml` | Reboots the Hermes Agent VM after confirmation | Used for controlled Hermes maintenance |

## Scripts (Playbook Commands Combined for Cleanliness)

| Script | What it does |
|---|---|
| `maintenance.sh` | Executes the general maintenance-related playbooks together |
| `reboot-pve.sh` | Runs the Proxmox VE reboot playbook |
| `reboot-truenas.sh` | Runs the TrueNAS SCALE reboot playbook |
| `reboot-management.sh` | Runs the Management VM reboot playbook |
| `reboot-vms.sh` | Runs the Linux VM and LXC reboot playbook |

## Configuration

Ansible Installation Commands via `pipx`:
- `pipx ensurepath`
- `pipx install --include-deps ansible`

The included `inventory.ini` and `ansible.cfg` files use placeholders for private information such as:

- IP addresses
- SSH usernames
- SSH private-key filenames
- Per-host SSH usernames (some hosts use specialized service accounts)
- TrueNAS SSH key paths

Replace the placeholders locally before running the playbooks.

The Ansible configuration uses strict SSH host-key verification with a dedicated file:

```ini
[defaults]
inventory = inventory.ini
host_key_checking = True
retry_files_enabled = False
stdout_callback = default
interpreter_python = auto_silent
timeout = 20
private_key_file = ~/.ssh/SSH-KEY-HERE

[ssh_connection]
ssh_args = -o UserKnownHostsFile=~/.ssh/known_hosts_ansible -o StrictHostKeyChecking=yes
```

## Recent Configuration Updates

I expanded the existing inventory to account for all three Jellyfin K3s nodes while retaining the original inventory groups. The `check-services.yml` playbook now validates K3s service status across the nodes, Kubernetes API and node readiness, Jellyfin deployment and pod readiness, its persistent volume and Longhorn volume health, and the externally accessible Jellyfin endpoint. I also updated baseline packages, AlmaLinux fact detection, and Oh My Zsh configuration.

I added the `files/` templates required by the Oh My Zsh playbook and the `host_vars/kuma-homepage.yml` override from the active Ansible configuration. Local machine backups, recovery snapshots, and private `.git` metadata are intentionally excluded from this export.

The Red Hat-family inventory group includes Fedora and Rocky Linux. Homepage and Uptime Kuma run in Docker on `kuma-homepage`; Uptime Kuma uses the rootless container image on the existing Docker Engine, replacing the former PM2 deployment. The Minecraft aliases are now `minecraft` for Server 1 and `minecraft2` for Server 2; configure their respective IP placeholders accordingly.

### Inventory Setup

The checked-in `inventory.ini` deliberately retains the original `ansible_host=IP` and `ansible_user=$USER` placeholder style. Before using this repository, replace every `IP` and `$USER` token with actual values. **Ansible INI inventory variables do not perform shell expansion of `$USER`.** In particular, configure the appropriate per-host service accounts for Proxmox, the monitoring LXC, the Jellyfin K3s nodes, and TrueNAS. Replace `SSH-KEY-HERE` in both the inventory and `ansible.cfg` with the filename of your SSH key. Set up a dedicated `~/.ssh/known_hosts_ansible` file with verified host keys before running playbooks.

```bash
ansible-inventory -i inventory.ini --graph
ansible all -m ping -i inventory.ini
ansible-playbook -i inventory.ini playbooks/check-services.yml
```

The cluster check expects Kubernetes nodes named `jellyfin-main`, `jellyfin-failover`, and `jellyfin-k3s-control-plane`, and assumes the Jellyfin deployment is in namespace `media` with a `jellyfin-state` PVC backed by Longhorn. Adapt the check if those names change.


### Containerized Application Health Checks

The service-health playbook checks the following application deployments without restarting or modifying them:

| Application | Inventory host | Health checks |
|---|---|---|
| Homepage | `kuma-homepage` | Docker runtime, configured container health checks, HTTP port 3000 |
| Uptime Kuma | `kuma-homepage` | Docker runtime, configured container health checks, HTTP port 3001 |
| Immich | `immich` | Docker runtime, Compose dependencies, configured health checks, `/api/server/ping` on port 2283 |
| Gitea | `rocky-gitea` | Docker runtime, Compose dependencies, configured health checks, `/api/healthz` on port 3000 |
| Honcho | `hermes-agent` | Docker runtime, Compose dependencies, configured health checks, local TCP port 8000 |
| File Browser | `truenas` | TrueNAS middleware app state and TCP reachability of port 30051 from the gateway |
| Jellyfin | Three K3s nodes | K3s services, API and node readiness, deployment, pods, PVC, Longhorn and public HTTPS endpoint |

Docker checks discover containers using image/name patterns and Compose project labels rather than fixed container IDs or version tags. They include stopped containers, ignore Compose one-off containers, and fail if an expected application is missing, a matching container is stopped, or a configured Docker health check is not healthy. Containers without a Docker health check are reported as such, not falsely labeled healthy. The Honcho and File Browser TCP checks verify listener reachability, not authenticated application functionality. The minimum container counts reflect the Immich and Honcho four-container stacks. If a deployment layout changes, adjust `docker_application_checks` in `playbooks/check-services.yml`.

The playbook uses only built-in Ansible modules and the existing Docker CLI, K3s CLI and TrueNAS middleware. Inventory placeholders must be configured locally; private addresses and SSH credentials are not included in the new checks. Existing native service checks remain unchanged.

```bash
ansible-playbook playbooks/check-services.yml --syntax-check
ansible-playbook playbooks/check-services.yml
```
