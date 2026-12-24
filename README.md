<p align="center">
  <img src="https://raw.githubusercontent.com/uranest/core/main/assets/logo.png" width="110" alt="Ura">
</p>

<h1 align="center">gpu</h1>

<p align="center">
  Pick a compute GPU from <a href="https://github.com/uranest/ura">ura</a>.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-0.0.1-2F74E8" alt="version 0.0.1">
</p>

---

Pick a compute GPU from Ura.

Tries Vulkan first, then OpenCL, then CUDA. `Gpu::open()` is the facade exception: it takes no backend and picks the first one that answers.

## Use

```
use "@/core"
use "@/gpu"

fn main() i32:
    gpu Gpu = match Gpu::open():
              case fail(why):
                  io::fatal(why)
                  return 1
              case ok(got): got
    io::out($"{gpu.name()}\n")
    return 0
```

Needs at least one of those backends on the machine.

## Files

```
_.ura
device/_.ura
device/open.ura
device/life.ura
```

Depends on `vulkan`, `opencl`, and `cuda`.

```
make          # install missing GPU C libraries if they are missing
make check
```

`ura install` installs the Ura package. The C library is installed by `make` in that package folder. If the C library is missing, the package prints the full folder path and the command to copy: `make -C` followed by that path.

## Used by

This library stays in [uranest](https://github.com/uranest). These apps use it:

No demo app in this tree uses it yet.

## Ura

- Compiler: [uranest/ura](https://github.com/uranest/ura)
- Site: [uranest.github.io/website](https://uranest.github.io/website)
- Repos: [github.com/uranest](https://github.com/uranest)
