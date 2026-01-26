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
const AnsiText = colorful.AnsiText;

std.debug.print(
    "{f}",
    AnsiText
        .from("Hello, World!")
        .bold()
        .fg(.yellow),
);
```

# inspirations
- [rust-ansi-term](https://github.com/ogham/rust-ansi-term/tree/master)
- [owo-colors](https://github.com/owo-colors/owo-colors/tree/main)
