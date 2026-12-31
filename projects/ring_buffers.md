# Ring Buffers, 4 ways

2026-12-29

[Repo Link](https://github.com/Noodl3r/)

# The goal
I Loooove single producer single consumer ring buffers. I've worked with them extensively and have written many implementations. This will be a longer term analysis of different implementation strategies for the traditional data structure. I have 4 primary interests
1. The classic Mute based C++ implementation
2. An optimized atomic based C++ implementation
3. Options 1 & 2 compiled with the [Faster Than Light Compiler](https://rysana.com/ftlc) instead of clang.
4. A unique implementation written in [blood](https://blood-lang.org/)[^1]!
[^1]: A new systems programming language

## The first steps
So the first step in this would be to decide on a testing apparatus. My testing framework will look something like this :

- [ ] A unified build system that can quickly and cleanly compile the various versions of the executables.
- [ ] Automatic profiling through CI/CD
- [ ] Testing across various configurations like ring sizes, mismatches in production / consumption rates.
- [ ] Future extension under more complex implementation constraints.
