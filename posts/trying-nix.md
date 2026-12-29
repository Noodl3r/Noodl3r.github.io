# Trying Nix

2026-07-07

[The New Nix Dotfiles Repo](https://github.com/Noodl3r/nixdots)

I've used Debian for about 3 years continuously with small periods of distrohopping to OpenSUSE and Arch. However I'd always end up returning to a reliable and consistent experience of Debian after random failures and issues from Arch. So Debian had 3 really big issues that would eventually cause problems.
- Driver incompatibility.
  - I had issues getting the touch screen to work on an older 2:1 laptop but after some finagling this would eventually be resolved. However in an ideal world this would have worked on the first run.
- The inability to bounce configs between devices.
  - As all imperative[^1] systems are, they generally require bash scripts, exported package lists, or other bandaid solutions when bringing up a device.
[^1]: Well well well.
- The incredibly old package management system (apt). This has two main problems
  - Extremely old pacages
    - Yes I know there are PPA's that can alleviate this problem, but apt is so decrepit, that it still [doens't evn have a zig compilier.](https://packages.debian.org/search?keywords=zig&searchon=names&suite=all&section=all&pow_referer=)
- Global package management
  - This is alleviated with things like pip venvs, externrc's, crates, etc. However, these solutions do not promise hermetic isolation like...

## Nix, The good
So what is Nix? Nix is a declarative package management system defined by the use of the Nix programming language. With Nix, you can declare the exact configuration you'd want across multiple configuration languages and styles, and these configs are built automatically for you. Notably this means you gain a few advantages over traditional configuration mechanisms.
- All configuration can be done directly in nix. This means you don't usually need to learn to specific toml, config DSLs, or lua to configure your programs. This isn't exactly always true, as you can see with my doom emacs config, but for most things it's very easy and possible.
- All configuration is centralized in a clearly version controllable block. This is also possible with things like [GNU Stow](https://www.gnu.org/software/stow/),  but a lot of these are very bandaged and improperly maintained. By centralizing all configs, it's obviously much easier to move stuff around between different computers and you can put everything into a singular git repo without needing submodules or anything.
- Nix's flake system allows for entirely hermetic package management. This means you can have as many versions of GCC installed, as you'd like, and a flake's lock file in a specific repo can direct the version of gcc your program compiles with. This is incredibly useful because it allows you to package entire projects as part of your development experiment. This means it's literally impossible to drift dependencies with other nix using developers on a project, solving a whole branch of issues.

## The Bad
However, Nix isn't without some flaws.
1. It's relatively dictatorial,
   - Lots of people have complained that now their repos are being littered with flake.nix and flake.lock files, people are constantly asking whether a repo is packaged for nix yet, etc. However, this is really not a large complaint or anything.
2. Lots of packages aren't very well supported
   - I mention above that a benefit of nix is that you can configure everything within the nix language. However, this isn't always true. For instance, Neovim, is famously very difficult to cleanly package for Nix. Whether you fight with nixvim and it's handling of packages, or nvf's relatively unflexible options, you can have some struggles for these types of programs.
3. The documentation
   - Famously, Nix has some of the worst documentation in the software world. This is not to blame anyone, there's a lot of work to be done, and writing good documentation is very hard. But it's a truth that lots of packages are very poorly documented and it can sometimes be difficult to see how to modify and interact with flakes.


## The Conclusion
Ultimately it's been a really cool experience, I'm very happy for making the switch over the Nix-land and I hope to continue working with it and experiencing it. I've had a couple struggles fighting and wrangling it, but I've learnt a lot and hope to further develop in this cool new ecosystem!
