# Leaving Vim for Emacs

2026-11-02

## Why?
I've used Vim for multiple years for all my text editing. Whether it be programming, note-taking, this silly blog, or everything in between. I loved how minimal and snappy Vim was in comparison to the slow juggernauts of IDEs or word processors. Vim motions were also an undeniably amazing help for development and work. I still believe it's entirely impossible and unreasonable to work with text in any way other than Vim motions, except for that one thing[^1].
[^1]: Agents :(

But after going to Nix, I realized that my digital minimalism with Vim has reached the point of annoyance. There are a few reasons for this:
1. Vim is famously really annoying to work with and configure on Nix due to its near-necessity of using various plugins, etc.
2. Working with tmux and doing everything in the terminal is fun, but if you want to work with files that contain images, etc., it's quite silly to be so beholden to Kitty's protocol for image processing.
3. The compilation workflow and debugging available in native Vim is pretty poor.

So this led me to want to experiment with other things... Namely, a more extensive, not purely text-based utility.

## So, Emacs
Emacs is likely the oldest piece of actively maintained software still in common use. It runs on elisp, functioning as elisp's primary interpreter and editing environment. Elisp is a whole discussion in itself, but it's a Lisp dialect that's primarily just used nowadays for configuring Emacs. Emacs is configured through directly running elisp in an interpreter and using that for literally everything. Moving the cursor? Elisp. Copy pasting from system clipboard? Elisp. Displaying LSP results? Elisp. This means that you get far more configuration options from Emacs than from any other text editor. Even Neovim, which extensively uses Lua, isn't built to function as a Lua interpreter, and Lua as a language is generally harder to write small scripts in than Emacs Lisp.

Emacs, as a result of this extensibility, has a lot of really cool features. It's able to do many things that aren't really possible in native Neovim, like rendering images, cleanly performing inline substitution of text, and integrating with other services like email. So I figured I may as well try it. Nix also has a very clean solution for Emacs, offering a simple unstraightened option for Doom Emacs[^2].
[^2]: Doom Emacs is basically a preset of Emacs that primarily offers Vim modes and a couple of useful preconfigurations.

## Looking forward
I've been using Emacs for a couple of weeks now. It was initially quite hard to learn the Emacs Lisp necessary to write small macros and so on, but it all eventually worked itself out. Now, most of my development is happening within Doom Emacs and I hope to upload some videos describing the development experience, especially as I have learned to integrate agentic programming into the development work.
