# colorful zig
A library for the Zig programming language to make the terminal colorful and cool. 

# installation
```
zig fetch --save git+https://github.com/guineapiguuhh/colorful-zig#main
```

adding to `build.zig`
```zig
const colorful_dep = b.dependency("colorful_zig", .{
    .target = target,
    .optimize = optimize,
});
const colorful = colorful_dep.module("colorful");

exe.root_module.addImport("colorful", colorful);
```

# usage
```zig
const colorful = @import("colorful");

std.debug.print(
    "{f}",
    colorful.paint("Hello world!\n", .{
        .fg_color = .{ .Yellow },
        .text_styles = &.{ .italic },
    })
);
```

# inspirations
- [rust-ansi-term](https://github.com/ogham/rust-ansi-term/tree/master)
- [owo-colors](https://github.com/owo-colors/owo-colors/tree/main)
