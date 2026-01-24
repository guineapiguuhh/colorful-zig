const std = @import("std");
const Io = std.Io;

const fg_prefix = "\x1b[38;";
const bg_prefix = "\x1b[48;";

pub const Color = union(enum) {
    ansi_color: AnsiColor,
    rgb_color: RGBColor,

    pub inline fn writeAsFg(self: Color, w: *Io.Writer) Io.Writer.Error!void {
        try switch (self) {
            inline else => |x| x.writeAsFg(w),
        };
    }

    pub inline fn writeAsBg(self: Color, w: *Io.Writer) Io.Writer.Error!void {
        try switch (self) {
            inline else => |x| x.writeAsBg(w),
        };
    }
};

pub const AnsiColor = enum(u8) {
    black = 0,
    red,
    green,
    yellow,
    blue,
    purple,
    cyan,
    white,

    gray = 8,
    bright_red,
    bright_green,
    bright_yellow,
    bright_blue,
    bright_purple,
    bright_cyan,
    bright_white,

    _,

    pub fn writeAsFg(self: AnsiColor, w: *Io.Writer) Io.Writer.Error!void {
        try w.print(fg_prefix ++ "5;{}m", .{@intFromEnum(self)});
    }

    pub inline fn writeAsBg(self: AnsiColor, w: *Io.Writer) Io.Writer.Error!void {
        try w.print(bg_prefix ++ "5;{}m", .{@intFromEnum(self)});
    }
};

pub const RGBColor = struct {
    r: u8,
    g: u8,
    b: u8,

    pub fn init(r: u8, g: u8, b: u8) RGBColor {
        return .{
            .r = r,
            .g = g,
            .b = b,
        };
    }

    pub inline fn writeAsFg(self: RGBColor, w: *Io.Writer) Io.Writer.Error!void {
        try w.print(fg_prefix ++ "2;{};{};{}m", .{ self.r, self.g, self.b });
    }

    pub inline fn writeAsBg(self: RGBColor, w: *Io.Writer) Io.Writer.Error!void {
        try w.print(bg_prefix ++ "2;{};{};{}m", .{ self.r, self.g, self.b });
    }
};
