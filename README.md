Arch linux system settings in a package.

# Install

Install [shlib](https://github.com/user827/shlib) and
[yay](https://aur.archlinux.org/packages/yay) first. The dependencies `sec` and
`rasdaemon` are in the AUR, so build with yay, which fetches them:

```
cp aur/PKGBUILD PKGBUILD
yay --build -i .
```

# Suppressing known errors

`sec-journal.service` mails every journal entry of priority error or higher to
root. Entries matching a line of `/etc/sec.d/suppress` are skipped; each line is
a Perl regular expression. That file is replaced on upgrade, so put local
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
