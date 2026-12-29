# Tmux sessionizing

2026-05-20

## Background motivation

[Link to all code](https://github.com/Noodl3r/tmux-sessionizer)

[Video demo](https://www.youtube.com/watch?v=Ki8UuiB_sjY)

I've always used a ton of Bash scripts for my main workflows, from generating homework templates from my LaTeX days to parsing webpages to build my local homework deadline calendars. But recently, as my [Inspiron](https://www.pcmag.com/reviews/dell-inspiron-16-2-in-1-7640?test_uuid=06f2t2mKxAWPbc1xmAn5J4t&test_variant=B) has begun dying a slow and painful death after three years of use, new problems have emerged.

With the occasional random power-offs and inability to sleep without fully shutting off, I'm no longer able to just leave each of my projects open on a different i3 tag. So I've begun exploring an old rite of passage for tiling window manager users who also use Vim: [tmux](https://github.com/tmux/tmux/wiki)

My main desire for tmux comes from its ability to maintain and hold sessions in a lightweight format that can be accessed later (using a script). These persistent sessions are useful for a few reasons:
* Quick on-the-fly customization that you can't achieve with standard text-based layout sessionizers.
* Multiple types of multiplexing, whether panes, windows, or scrolls. Although I typically only ever use panes.
* Better text-resizing handling than the built-in kitty options.
* The sessions take up very little space and can be nearly constantly updated or stored using plugins like [resurrect](https://github.com/tmux/tmux/wiki) and [continuum](https://github.com/tmux-plugins/tmux-continuum).

So how do we go about this? The most famous starting point for a sessionizing script would be the well-known [Primeagen](https://github.com/tmux-plugins/tmux-continuum) script. But this script has a few problems in my opinion:
* The ability to make multiple sessions on the same project seems like a negative and can only lead to confusion.
* There's no reason to allow multiple entry points into the same directory (using the [tmux] tag doesn't improve this).
* It's lacking the ability to quickly clone from remote repos / create new sessions in new local directories.

So here I can introduce an improved sessionizing script that fulfills the original goals of Primeagen's script while being just slightly longer.

Here are a few options and improvements:
* Paths are cleaned up to be shorter and cleaner.
* You can clone any Codeberg or GitLab repo by entering it directly into the fzf field, where you can then select a destination from your home or current directory.
* If an active session exists in the parent directory of the one you are looking for, it attaches to that session.
* No need for a config file!

## Visual Walkthrough
So let's see some of this: here you'll see how I edit the website from my terminal. This is a persistent session that runs constantly on my laptop and allows me to constantly locally build and iterate on the blog.

When using my splits, I generally have one pane that runs / monitors the server I'm working on (in this instance, the localhost serving the site) and a second that controls my version control in the lower right. Then Neovim / my text editor runs in the main pane in the middle. Many people have told me that this is suboptimal.

So here's a visual of the splits:
![Image of TMUX Splits](https://img.dylansh.dev/2026-05-22_04-09.webp)

Then we cover the wonderful sessionizing script linked at the top of the article. Essentially, it requires you to declare a few directories you're interested in as well as a default directory you'd like new repos / sessions to be created in. In my case, it's `$HOME/dev/` for reusability and portability.

The script presumes that in each directory under your dev directory, you have one project that will contain one session. If there's already a session, it'll attach to the old one, and if there isn't, it'll initialize one at the project's root. You're also able to call from within one session to another, and it'll handle detaching before attaching very elegantly.

Here's an image of the script being called as a tmux popup:
![Image](https://img.dylansh.dev/2026-05-22_03-17.webp)

The script is also able to add new local directories and sessions. But it most notably has the ability to pull from GitHub / Codeberg and clone locally. But that write-up will have to come later!
