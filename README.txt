STASIS
======


BUILDING
--------

Copy the templates and edit them.

        cp config.lua.example config.lua
        cp default.lua.example default.lua

Run as normal user. Release escalates to root when needed.

        make build       Build packages, assemble workspace/preview/.
        make tests       Audit rootfs. Static linkage, purity, permissions.
        make release     Two-stage chroot rebuild. Tarball in workspace-release/dist/.

Release needs root for chroot and finalization. It escalates via su
with the password from .env.

        echo 'STASIS_ROOT_PASSWORD=yourpassword' > .env

.env is gitignored.


UPGRADING
---------

Stasis upgrades by rebuilding from source.

        git pull # or bump versions and hashes in system/*/pkg.lua yourself
        diff config.lua config.lua.example
        diff default.lua default.lua.example
        make build && make tests && make release

Install the new release on target. Manual sysadmin step.


FIRST-TIME INSTALL
------------------

From a running Linux system.

        1. Clone the repo.
        2. Edit config.lua and default.lua.
        3. Set kernelConfig in config.lua to your hardware kernel config.
        4. make build && make release
        5. Extract the release tarball to the target disk.
        6. Chroot in. Install GRUB.
        7. Reboot.


KIVOTOS
-------

*Subject to renaming and this section is not complete.

Source tarball archive for offline and air-gapped builds. Downloads
every source from system/*/pkg.lua into kivotos/<commit>/.

        lua tools/kivotos.lua fetch $(git rev-parse HEAD)

Each commit directory is a complete snapshot. Old snapshots coexist.
Prune by removing directories.

Serve over LAN.

        lua tools/kivotos.lua serve [port]

Directory listing on port 8080. Other machines download tarballs
directly. SHA-256 verified regardless of source.


ADDENDUM
--------

make image and make qemu are temporary targets. They will be removed
when make release is the sole deliverable.
