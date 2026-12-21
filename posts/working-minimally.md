# Working on a minimal config

2026-06-04

My work this Summer is at a company that provides low latency capital market
infrastructure. As a result they have very severe rules and security around
plugins, con figs, and personal tooling. So this means that all development must
happen on VM's running on local servers and nothing can leave the local network.

Unfortunately this means by beautiful [standard work flow](/Tmux-Sessionizer)
wasn't really an option. Especially as the old Ubuntu20 VMs didn't even have lua
interpreters. As a result, I needed to switch back to a very stripped down vimrc
to do all my development work. Here I would learn some lessons about minimal
tool chains I would bring back out into my main workflow.

## Vim

I was able to get a Vim 8.9 binary from a coworker, he had also gotten a couple
configured plugins such as [YCM](https://github.com/ycm-core/YouCompleteMe) and
Doxygen which allowed for some scaffolding for some additional vimscript
pluggins I wrote that allowed for simple integration between tmux and vim for
compilation.
