# colorful zig
A library for the Zig programming language to make the terminal colorful and cool. 

# installation
```
zig fetch --save git+https://github.com/guineapiguuhh/colorful-zig
```

adding to `build.zig`
```zig
const colorful_dep = b.dependency("colorful_zig", .{
    .target = target,
    .optimize = optimize,
});
const colorful = colorful_dep.module("colorful");

// Adding to the main module...
exe.root_module.addImport("colorful", colorful)
```

# exemples
## Hello world!
```zig
const colorful = @import("colorful");

std.debug.print(
    "{f}",
    colorful.paint("Hello world!\n", .{
        .fg_color = .ansi(.yellow),
        .styles = &.{.italic},
    })
);
```
