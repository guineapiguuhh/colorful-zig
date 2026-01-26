const std = @import("std");
const Io = std.Io;

pub const Color = union(enum) {
    Black,
    Red,
    Green,
    Yellow,
    Blue,
    Purple,
    Cyan,
    White,

    fixed: u8,
    rgb: RGBColor,

    pub inline fn writeFgCode(self: Color, w: *Io.Writer) Io.Writer.Error!void {
        switch (self) {
            .Black => _ = try w.write("30"),
            .Red => _ = try w.write("31"),
            .Green => _ = try w.write("32"),
            .Yellow => _ = try w.write("33"),
            .Blue => _ = try w.write("34"),
            .Purple => _ = try w.write("35"),
            .Cyan => _ = try w.write("36"),
            .White => _ = try w.write("37"),

            .fixed => |x| try w.print("38;5;{}", .{x}),
            .rgb => |x| try w.print("38;2;{};{};{}", .{ x.r, x.g, x.b }),
        }
    }

    pub inline fn writeBgCode(self: Color, w: *Io.Writer) Io.Writer.Error!void {
        switch (self) {
            .Black => _ = try w.write("40"),
            .Red => _ = try w.write("41"),
            .Green => _ = try w.write("42"),
            .Yellow => _ = try w.write("43"),
            .Blue => _ = try w.write("44"),
            .Purple => _ = try w.write("45"),
            .Cyan => _ = try w.write("46"),
            .White => _ = try w.write("47"),

            .fixed => |x| try w.print("48;5;{}", .{x}),
            .rgb => |x| try w.print("48;2;{};{};{}", .{ x.r, x.g, x.b }),
        }
    }
};

const RGBColor = struct {
    r: u8,
    g: u8,
    b: u8,
};
