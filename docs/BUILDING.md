# Building ChockUbuntu

## Current status

The repository is at its initial configuration stage. It does **not** yet produce a bootable ISO.

The scripts currently configure an existing Ubuntu 24.04 installation and deploy optional branding assets. They are not an ISO remastering pipeline.

## Installer decision

ChockUbuntu will retain the Ubuntu installer experience. The project will not add Calamares.

The exact integration method must be selected and tested against Ubuntu 24.04 installation media before an ISO can be published. Installer settings must never silently install to a user's disk.

## Planned ISO pipeline

1. Pin and verify the official Ubuntu 24.04 base image.
2. Extract the live filesystem in a reproducible build environment.
3. Apply ChockUbuntu package selection and desktop configuration.
4. Add approved branding assets.
5. Preserve and test Ubuntu boot and installer components.
6. Rebuild ISO filesystem and boot metadata.
7. Boot-test the result in a virtual machine.
8. Publish checksums and build metadata with each test release.

## Local validation

```bash
bash -n scripts/configure-system.sh
bash -n scripts/apply-branding.sh
```

Run the configuration script only in a disposable Ubuntu 24.04 test environment. Package installation requires administrator privileges.
