# Maintainer: me

pkgname=arch-setup
# Taken from the checkout. With no pkgver() makepkg leaves this file alone
pkgver=$(git describe | sed 's/^v//;s/\([^-]*-g\)/r\1/;s/-/./g')
pkgrel=1
pkgdesc='A collection of Arch linux system settings'
arch=('any')
depends=(
    yay shlib pacman-contrib reflector smtp-forwarder s-nail
    lsof audit smartmontools etckeeper sec lm_sensors rrdtool lighttpd
    rasdaemon sysstat man htop man-pages xf86-input-evdev sudo libnotify
)
makedepends=(
    git
)
optdepends=(
    edac-utils
    'network-hardening: run nvim without network access'
    'git: git-local-daemon, sharerepo, sharepull and sharepush'
    'xorg-xauth: sux and suxp'
    'zsh: myip'
    'mpv: the xsecurelock saver'
)
backup=(
    etc/sec.d/crit.sec
    etc/security/limits.d/"$pkgname".user.conf
)
license=('Apache-2.0' 'GPL-2.0-only') # GPL: bin/myip
url="https://github.com/routakone/arch-setup.git"
source=("$pkgname::git+file://$PWD#commit=$(git rev-parse HEAD)?signed")
validpgpkeys=(D47AF080A89B17BA083053B68DFE60B7327D52D6) # routakone
sha256sums=(SKIP)

install=$pkgname.install

package() {
  builder_uid=944
  builder_gid=944

  cd "$pkgname"

  # Warn about permissions if not correct
  mkdir -m700 "$pkgdir"/boot

  mkdir -p "$pkgdir"/usr/lib/sysctl.d
  install -D -m644 sysctl.d/* "$pkgdir"/usr/lib/sysctl.d/

  mkdir -p "$pkgdir"/usr/lib/systemd/system
  #install -D -m644 systemd/* "$pkgdir"/usr/lib/systemd/system/
  (cd systemd && find -type f -exec install -m644 -D '{}' "$pkgdir"/usr/lib/systemd/system/'{}' \; )
  install -D -m644 -t "$pkgdir"/usr/lib/systemd/user systemd-user/*

  mkdir -p "$pkgdir"/usr/lib/sysusers.d
  install -D -m644 sysusers.d/* "$pkgdir"/usr/lib/sysusers.d/

  mkdir -p "$pkgdir"/usr/lib/tmpfiles.d
  install -D -m644 tmpfiles.d/* "$pkgdir"/usr/lib/tmpfiles.d/

  mkdir -p "$pkgdir"/usr/lib/xsecurelock
  install -D -m755 xsecurelock/* "$pkgdir"/usr/lib/xsecurelock/

  mkdir -p "$pkgdir"/usr/bin
  install -D -m755 bin/* "$pkgdir"/usr/bin/

  mkdir -p "$pkgdir"/usr/local/bin
  install -D -m755 local/bin/* "$pkgdir"/usr/local/bin/

  mkdir -p "$pkgdir/usr/lib/$pkgname/"
  install -D -m755 lib/* "$pkgdir/usr/lib/$pkgname/"

  mkdir -m 755 "$pkgdir"/etc
  (cd etc && find -type f -exec install -m644 -D '{}' "$pkgdir"/etc/'{}' \; )
  mkdir -m 755 "$pkgdir"/etc/audit "$pkgdir"/etc/audit/rules.d
  install -D -m644 audit.d/* "$pkgdir"/etc/audit/rules.d/

  mkdir -m 750 "$pkgdir"/etc/sudoers.d
  install -m600 sudoers.d/* "$pkgdir"/etc/sudoers.d/

  install -d -m 755 "$pkgdir"/etc/security/limits.d
  install -m600 limits.d/user.conf "$pkgdir"/etc/security/limits.d/"$pkgname".user.conf



  #For swapfile
  #should be a subvolume
  #mkdir -m700 "$pkgdir"/swap


  mkdir -m755 "$pkgdir"/etc/sec.d
  install -D -m644 sec.d/* "$pkgdir"/etc/sec.d/


  mkdir -p "$pkgdir"/var/cache

  mkdir -m750 "$pkgdir"/var/cache/builder
  mkdir -m700 "$pkgdir"/var/cache/builder/.gnupg
  install -m600 builder/gnupg/* "$pkgdir"/var/cache/builder/.gnupg/
  chown -R "${builder_uid}:$builder_gid" "$pkgdir"/var/cache/builder

  mkdir -m755 "$pkgdir"/var/log
  mkdir -m755 "$pkgdir"/var/log/aurup
  chown "${builder_uid}:$builder_gid" "$pkgdir"/var/log/aurup
  # tmpfiles.d creates yay under it, as a subvolume where it can
  mkdir -m755 "$pkgdir"/var/cache/aurup
  chown "${builder_uid}:$builder_gid" "$pkgdir"/var/cache/aurup

  mkdir -m755 "$pkgdir"/srv "$pkgdir"/srv/myhttp "$pkgdir"/srv/myhttp/sensord
  chown 33:33 "$pkgdir"/srv/myhttp/sensord
  install -m644 http/* "$pkgdir"/srv/myhttp/
}

# vim: filetype=PKGBUILD
