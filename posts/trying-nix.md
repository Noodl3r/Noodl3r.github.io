# Trying Nix

2026-07-07

[The New Nix Dotfiles Repo](https://github.com/Noodl3r/nixdots)

I've used Debian for about 3 years continuously with small periods of distrohopping to OpenSUSE and Arch. However I'd always end up returning to a reliable and consistent experience of Debian after random failures and issues from Arch. So Debian had 3 really big issues that would eventually cause problems.
- Driver incompatibility.
  - I had issues getting the touch screen to work on an older 2:1 laptop but after some finagling this would eventually be resolved. However in an ideal world this would have worked on the first run.
- The inability to bounce configs between devices.
  - As all imperative[^1] systems are, they generally require bash scripts, exported package lists, or other bandaid solutions when bringing up a device.
[^1]: Well well well.
- The incredibly old package management system (apt).
        - Yes I know there are PPA's that can alleviate this problem, but apt is so decrepit, that it still [doens't evn have a zig compilier.](https://packages.debian.org/search?keywords=zig&searchon=names&suite=all&section=all&pow_referer=)
        - This leads to huge issues, with needing to manually download everything off git then manually manage all the dependencies. This then leads to dependency hell between globally managed packages.
