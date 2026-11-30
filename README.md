Arch linux system settings in a package.

# Install

Install [shlib](https://github.com/user827/shlib) and
[yay](https://aur.archlinux.org/packages/yay) first. The dependencies `sec` and
`rasdaemon` are in the AUR, so build with yay, which fetches them:

```
cp aur/PKGBUILD PKGBUILD
yay --build -i .
```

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
