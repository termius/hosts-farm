# Farm server on DigitalOcean

Ansible playbooks that create the CI farm droplet through the DigitalOcean API, configure it and bring up
the farm services on it.

| Playbook | What it does |
|---|---|
| `provision.yml` | Creates the droplet with the SSH keys of the DigitalOcean account (or finds it by name and tag) and its cloud firewall |
| `configure.yml` | Installs Docker, adds swap, allows SSH logins only with a key |
| `users.yml` | Asks for a login, a password and a public SSH key and adds the user with `sudo` |
| `deploy.yml` | Checks out `master` from GitHub to `/opt/hosts-farm` on the server, builds and starts the services used by the tests one by one and removes the rest |
| `site.yml` | All of the above in order |
| `destroy.yml` | Deletes the droplet and the firewall |

## Requirements

- `ansible-core` 2.16+ (`brew install ansible` or `pipx install ansible-core`);
- a DigitalOcean API token with write access in `DO_API_TOKEN`;
- your SSH key in the DigitalOcean account (Settings → Security → SSH keys) for a new droplet;
- the VPN: the server's own SSH (port 22) is open only to `admin_ssh_sources`.

## Run

```bash
cd ansible
export DO_API_TOKEN=...

ansible-playbook site.yml                   # everything
ansible-playbook site.yml --tags deploy     # only redeploy the farm, e.g. after a new host is merged
ansible-playbook site.yml --tags configure  # only the server settings
ansible-playbook destroy.yml -e confirm_destroy=hosts-farm
```

The provisioning step always runs: it finds the droplet and gives its IP to the other steps.

`deploy.yml` takes the farm from `farm_branch` (`master`) on GitHub, so a new host must be merged first.
The services are built and started on the server itself, without a docker context.

## Access

On a new droplet Ansible logs in as `root` with the SSH keys of the DigitalOcean account.

`users.yml` asks for a login, a password and a public SSH key and adds that user with `sudo` and Docker
access. The user logs in only with the key, through the VPN; the password is for `sudo`. Leave the login empty to skip it:

```bash
ansible-playbook site.yml --tags users
```

## Settings

All in `group_vars/all.yml`, any of them can be overridden with `-e`:

- `droplet_*` — name, tag, region, size and image;
- `admin_ssh_sources` — the addresses allowed to the server's SSH;
- `farm_inbound_rules` — the farm ports open to everyone, CI runners included;
- `farm_services` — the services the nodejs tests use in CI. Every other service is stopped
  and removed, except the ones the listed services depend on (`chain1` needs `chain2`, `chain3` and their
  proxies). When the tests start using a new host, add it here.

## Adopting an existing droplet

The droplet is found by `droplet_name` among the droplets with `droplet_tag`. To manage a droplet created
by hand, add the `ci-host-farm` tag to it in the DigitalOcean console and set `droplet_name` to its name.
