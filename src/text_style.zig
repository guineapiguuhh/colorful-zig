const std = @import("std");
const Io = std.Io;

pub const TextStyle = enum(u32) {
    bold = 1,
    dimmed,
    italic,
    underline,
    blink,
    reversed = 7,
    hidden,
    strikethrough,

    pub inline fn writeCode(self: TextStyle, w: *Io.Writer) Io.Writer.Error!void {
        try w.print("{}", .{@intFromEnum(self)});
    }

    pub fn format(self: TextStyle, writer: *Io.Writer) Io.Writer.Error!void {
        try self.writeCode(writer);
    }
};
