# Leaving Vim for Emacs

2026-12-01

## Why?
I've used vim for multiple years for all my text editing. Whether it be programming, note taking, this silly blog, everything. I loved how minimal and snappy vim was in comparison to the slow juggernauts of IDEs or word processors. Vim motions were also an undeniably amazing help for development and work. I still believe it's entirely impossible and unreasonable to work with text in anyway other than vim motions, except for that one thing...[^1].
[^1]: Agents :(

But after going to Nix, I realized that my digital minimalism of vim has gotten to a point of annoyance. There are a few reasons for this :
1. Vim is famously really annoying to work with and configure on Nix due to it's near need of various plugins etc.
2. Tmux and terminal based everything is fun, but if you want to work with files that contain images etc, it's quite silly to be super beholden to kitty protocol image processing.
3. The compilation work flow and debugging available in native vim is pretty poor.

So this led me to want to experiment with other things... Namely a more extensive, not purely text based utility.

## So Emacs,
Emacs is likely the oldest piece of actively maintained software still in common use. It runs on elisp, functioning as elisp's primary interpreter and editing environment. Elisp is a whole discussion of itself, but it's a lisp fork that's primarily just used now a days for configuring emacs. Emacs is configured through diretly running elisp in an interpreter and using that for literally everything. Moving the cursor? Elisp. Copy pasting from system clipboard? Elisp. Displaying LSP results? Elisp. This mean that you get way more configuration possible from emacs than any other text editor. Even Neovim which extensively uses Lua, isn't built to function as a lua interpreter, and lua as a language is generally harder to write small scripts for then elisp.

Emacs as a result of this extensibility has a lot of really cool features, it's able to do many things that isn't really possible in native neovim, like rendering images, cleanly performing inline substitution of text and integrating with other services like email. So I figured I may as well try it. Nix also has a very clean solution to emacs, offering a clean and simple unrolled option for Doom Emacs[^2].
[^2]: Doom emacs is basically a preset of emacs that primarily offers vim modes and a couple useful preconfigurations.

## Looking forward
I've been using emacs for a couple weeks now, and it was initially quite hard to learn the elisp necessary to write small macros etc, it all eventually worked itself out. Now, most my development is happening within Doom Emacs and I hope to upload some videos describing the development experience, especially as I have learnt to integrate agentic programming into the development work.
