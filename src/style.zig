const std = @import("std");
const Io = std.Io;

pub const Style = enum(u32) {
    bold = 1,
    dimmed,
    italic,
    underline,
    blink,
    reversed = 7,
    hidden,
    strikethrough,

    reset = 0,

    pub inline fn write(self: Style, w: *Io.Writer) Io.Writer.Error!void {
        try w.print("\x1b[{}m", .{@intFromEnum(self)});
    }

    pub fn format(self: Style, writer: *Io.Writer) Io.Writer.Error!void {
        try self.write(writer);
    }
};
