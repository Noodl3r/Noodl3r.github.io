# Working on a minimal config

2026-06-04

My work this summer is at a company that provides low-latency capital market
infrastructure. As a result they have very severe rules and security around
plugins, configs, and personal tooling. This means that all development must
happen on VMs running on local servers and nothing can leave the local network.

Unfortunately, this means my beautiful [standard workflow](/Tmux-Sessionizer)
wasn't really an option. Especially since the old Ubuntu 20 VMs didn't even have
Lua interpreters. As a result, I needed to switch back to a very stripped-down
vimrc to do all my development work. Here I would learn some lessons about
minimal toolchains that I would bring back into my main workflow.

## Vim

I was able to get a Vim 8.9 binary from a coworker. He had also gotten a couple
of configured plugins such as [YCM](https://github.com/ycm-core/YouCompleteMe)
and Doxygen, which allowed for some scaffolding for some additional Vimscript
plugins I wrote that allowed for simple integration between tmux and Vim for
compilation.
