Arch linux system settings in a package.

# Install

Install [shlib](https://github.com/routakone/shlib) and
[yay](https://aur.archlinux.org/packages/yay) first. The dependencies `sec` and
`rasdaemon` are in the AUR, so build with yay, which fetches them:

```
yay --build -i .
```

# Telling the users of errors

`sec-journal.service` watches the journal for entries of priority error or
higher, `sec-journal-warn.service` for memory errors and `sec-audit.service`
for AppArmor denials. What they find goes to `/var/lib/syswatch/events`, which
the `users` group can read: the time and the kind of the event, like `System
error`, and never the logged line. So a user who may not read the journal
learns that there is something to look at, and no more.

- On the desktop `syswatch.service` of the user shows the events as
  notifications, also the ones that came when the user was not logged in.
  Enable it for everyone with `systemctl --global enable syswatch.service`; it
  starts at the next login.
- In a terminal `syswatch` prints the events not seen yet and takes them as
  seen. `syswatch --count` prints their number, for a status line.

`aur.service` adds an event when there are updates.

## Suppressing known errors

Entries matching a line of `/etc/sec.d/suppress` are skipped; each line is a
Perl regular expression. That file is replaced on upgrade, so put local
patterns in `/etc/sec.d/suppress.local`.

# Hiding the processes of other users

`proc-hidepid.service` remounts `/proc` with `hidepid=2,gid=proc`, after which a
user sees only their own processes. It is not enabled by default:

```
systemctl enable proc-hidepid.service
gpasswd -a USER proc
```

Reboot afterwards. The members of the `proc` group keep seeing every process.
`hidepid COMMAND` runs a command without that group and `nohidepid COMMAND`
with it. Both call sudo themselves; `hidepid` is allowed for the `users` group
without a password.

# AUR build directory

`aurup` builds as the `builder` user in `/var/cache/aurup/yay`. On btrfs the
directory is created as a subvolume, which keeps it out of the snapshots of
`/`. A directory left there by an earlier version of the package stays a
directory. To replace it:

```
rm -r /var/cache/aurup/yay
systemd-tmpfiles --create /usr/lib/tmpfiles.d/arch-setup.conf
```

Nothing empties the directory by itself: run `aurmatic -Sc` as root for that.

# Suspend at the login screen

The GDM login screen suspends the machine after 15 minutes without input, also
while the machine is in use over ssh. The login screen has settings of its own,
so the power settings of a user do not change this, and the package leaves it
as it is. To turn it off, create `/etc/dconf/profile/gdm`, which replaces the
profile gdm ships and adds a system database to it:

```
user-db:user
system-db:gdm
file-db:/usr/share/gdm/greeter-dconf-defaults
```

and `/etc/dconf/db/gdm.d/00-no-suspend`:

```
[org/gnome/settings-daemon/plugins/power]
sleep-inactive-ac-type='nothing'
```

On battery the key is `sleep-inactive-battery-type`. Then build the database
and check that the login screen sees the setting:

```
dconf update
DCONF_PROFILE=gdm gsettings get org.gnome.settings-daemon.plugins.power sleep-inactive-ac-type
```

A login screen that is already running keeps the old setting. It starts anew
when a user logs out; when nobody is logged in, restart it with
`systemctl restart gdm`, which ends every graphical session.

# Sensors index creation

```
sensord --load-average --rrd-file /var/log/sensord.rrd --rrd-cgi /srv/myhttp/sensord > index.rrdcgi
```
Use `rrdinfo` to see which metrics are available

# AMDGPU Manual installation

```
pacmatic -S mesa vulkan-radeon xf86-video-amdgpu libva-mesa-driver mesa-vdpau
```

Make sure amdvlk is not installed
[amdvlk black bars gtk
4](https://www.reddit.com/r/gnome/comments/1fsf6wz/thick_black_borders_around_some_windows/)

# License

Apache-2.0, see `LICENSE`. `bin/myip` comes from grml and is licensed under the
GPL v2.
