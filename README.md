# gpu

Pick a compute GPU from Ura.

Tries Vulkan first, then OpenCL, then CUDA.

## Use

```
use "@/core"
use "@/gpu"

fn main() i32:
    match Gpu::open():
        case ok(gpu):
            io::out($"{gpu.name()}\n")
        case fail(why):
            io::err($"{why}\n")
            return 1
        case pending():
            return 1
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

## Examples

This is a reusable library. It stays in [uranest](https://github.com/uranest).
Apps and demos that use it live on [mohammedhrima](https://github.com/mohammedhrima).
