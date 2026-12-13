# ChockUbuntu

**A lighter taste of Linux.**

ChockUbuntu is an independent, chocolate-themed Linux distribution project by **AtDev Dev**, built on **Ubuntu 24.04 LTS** with the **XFCE** desktop.

> **Project status:** early development. This repository contains initial system configuration and development scripts. A bootable ISO is not available yet.

## Project goals

- Provide a lightweight desktop based on Ubuntu 24.04 LTS.
- Use XFCE as the default desktop environment.
- Retain the Ubuntu installer experience; ChockUbuntu will not use Calamares.
- Make system configuration reproducible and reviewable.
- Apply original ChockUbuntu branding without compromising usability.
- Keep the project open source under the MIT License.

## Initial platform

| Component | Choice |
| --- | --- |
| Base distribution | Ubuntu 24.04 LTS |
| Architecture | amd64 (x86_64) |
| Desktop environment | XFCE |
| Installer | Ubuntu installer |
| Package manager | APT |
| Init system | systemd |
| License | MIT |

## Repository layout

```text
.
├── .github/workflows/validate.yml
├── branding/README.md
├── config/packages/minimal.txt
├── docs/BUILDING.md
├── scripts/
│   ├── apply-branding.sh
│   └── configure-system.sh
├── .gitignore
├── LICENSE
└── README.md
```

## Development

The scripts in `scripts/` configure an existing Ubuntu 24.04 installation. Run them only in a disposable test environment until the image-building process is complete.

### Configure a test installation

1. Install a clean Ubuntu 24.04 system.
2. Clone this repository.
3. Review the package list and scripts.
4. Run the configuration script with administrator privileges:

```bash
sudo bash ./scripts/configure-system.sh
```

5. Apply branding after adding original assets:

```bash
sudo bash ./scripts/apply-branding.sh
```

These scripts do not repartition disks, replace the kernel, or perform an unattended OS installation.

## Building an ISO

The automated ISO image-building pipeline is not implemented yet. See [docs/BUILDING.md](docs/BUILDING.md) for the current status and next steps. Do not treat this repository as a source of installable ChockUbuntu images yet.

## Contributing

Contributions are welcome. Keep changes focused, document new packages, and test shell scripts with:

```bash
bash -n scripts/*.sh
```

## License

ChockUbuntu is released under the [MIT License](LICENSE).

## Credits

- Ubuntu is a trademark of Canonical Ltd. ChockUbuntu is an independent project and is not affiliated with or endorsed by Canonical.
- XFCE is developed by the Xfce project.
- ChockUbuntu and its branding are developed by AtDev Dev.
