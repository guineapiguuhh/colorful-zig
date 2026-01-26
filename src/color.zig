const AnsiText = @import("AnsiText.zig");
const std = @import("std");
const Io = std.Io;

pub const Color = union(enum) {
    black,
    red,
    green,
    yellow,
    blue,
    purple,
    cyan,
    white,

    fixed: u8,
    rgb: RGBColor,

    pub inline fn writeFgCode(self: Color, w: *Io.Writer) Io.Writer.Error!void {
        switch (self) {
            .black => _ = try w.write("30"),
            .red => _ = try w.write("31"),
            .green => _ = try w.write("32"),
            .yellow => _ = try w.write("33"),
            .blue => _ = try w.write("34"),
            .purple => _ = try w.write("35"),
            .cyan => _ = try w.write("36"),
            .white => _ = try w.write("37"),

            .fixed => |x| try w.print("38;5;{}", .{x}),
            .rgb => |x| try w.print("38;2;{};{};{}", .{ x.r, x.g, x.b }),
        }
    }

    pub inline fn writeBgCode(self: Color, w: *Io.Writer) Io.Writer.Error!void {
        switch (self) {
            .black => _ = try w.write("40"),
            .red => _ = try w.write("41"),
            .green => _ = try w.write("42"),
            .yellow => _ = try w.write("43"),
            .blue => _ = try w.write("44"),
            .purple => _ = try w.write("45"),
            .cyan => _ = try w.write("46"),
            .white => _ = try w.write("47"),

            .fixed => |x| try w.print("48;5;{}", .{x}),
            .rgb => |x| try w.print("48;2;{};{};{}", .{ x.r, x.g, x.b }),
        }
    }

    pub fn paintAsFg(self: Color, buffer: []const u8) AnsiText {
        var text = AnsiText.from(buffer);
        text.style.fg_color = self;
        return text;
    }

    pub fn paintAsBg(self: Color, buffer: []const u8) AnsiText {
        var text = AnsiText.from(buffer);
        text.style.bg_color = self;
        return text;
    }
};

const RGBColor = struct {
    r: u8,
    g: u8,
    b: u8,

    pub fn init(r: u8, g: u8, b: u8) RGBColor {
        return RGBColor{ .r = r, .g = g, .b = b };
    }
};
