# Workflow discussion

2026-04-12

## So what makes a good workflow?

My main goals for this workflow follow a couple of guidelines:
* Speed: everything should be one or two key presses away.
* Durability: everything must be consistent and resilient to changes.

So what are the specific aspects of the workflow that we have to optimize?

| Scope        | Solution   |
| :---:        | :---:      |
| OS           | Debian     |
| Window Manager | i3[^1]  |
| Sessions     | tmux       |
| Text Editing | Neovim     |

[^1]: Much to the chagrin of Wayland-loving John and others.

After experimenting with a few window management options like [OXWM](https://github.com/oxwm/oxwm), [DWM](https://dwm.suckless.org/), and [Hyprland](https://hypr.land/), I'd ultimately end up settling on i3. There are a couple of reasons:

* i3 is so simple to configure; DWM required tons of recompilation and was thus incredibly slow to iterate with.
Whenever I wanted to test another change or break out a window, it required tons of patching and modifications in [Xephyr](https://wiki.archlinux.org/title/Xephyr). i3, on the other hand, allows 90% of its config to be done in a single file, and its API is incredibly accessible for simple shell scripting to control the rest of its behavior.
* I dislike Wayland because it's too new for not much gain; the time I'd need to invest in learning Wayland doesn't seem to offer many real advantages. Sorry, [Niri fans](https://wiki.archlinux.org/title/Xephyr)
* The tiling on i3 just flows best with my way of thinking, especially with a small autotiling script I wrote. The window manager allows for a great mix of program-based workspace pinning, automatic tiling, and gaps/vanity features with [picom](https://github.com/yshui/picom)

tmux is used for two things: multiplexing in kitty and session persistence. I use the splits in tmux because they handle text movement and artifacting even better than the native panes. But the main benefit of tmux comes from its session persistence combined with searchable sessions. I write extensively about this in [this post](/Tmux-Sessionizer).

Using Neovim is fairly intuitive. I am not smart enough to use Emacs[^2], and large Electron-based apps like VS Code are terrible for battery, performance, and **aura**. So this leaves Neovim as the main option. Its near-endless configurability has allowed me to land on a config I find perfectly usable for nearly all applications. It focuses on simplicity, not breaking out into multiple subdirectories while coming in at under 400 LOC. This simplicity allows for quick fixes for breaking changes, which is not possible in larger projects like NvCHAD, and very fast boot times. You can find the repo here: [Neovim Config](https://github.com/Noodl3r/nvim-config). Note that it requires the modern 12.0 standard and won't be backwards compatible as it relies on the new vim-plug to simplify plugin management. The use of vim-plug may be slightly "suboptimal" in light of lazy-loading solutions like lazy or what have you, but these complications don't feel meaningful when you're already dealing with sub-50 millisecond start times. Eventually I'll release a write-up about how I edit Typst, C, C++, and do basically everything within my minimal Neovim config.

[^2]: and it doesn't even have a good text editor!
