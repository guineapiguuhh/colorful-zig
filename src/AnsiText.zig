const std = @import("std");
const Io = std.Io;
const Color = @import("color.zig").Color;
const TextStyle = @import("text_style.zig").TextStyle;

const Self = @This();

buffer: []const u8,

bg_color: ?Color = null,
fg_color: ?Color = null,
text_styles: []const TextStyle = &.{},

pub fn from(buffer: []const u8) Self {
    return .{ .buffer = buffer };
}

pub fn clear(self: *Self) void {
    self.bg_color = null;
    self.fg_color = null;
    self.styles = &.{};
}

pub fn write(self: Self, w: *Io.Writer) Io.Writer.Error!void {
    for (self.text_styles) |style| {
        _ = try w.write("\x1b[");
        try style.writeCode(w);
        _ = try w.write("m");
    }

    if (self.fg_color) |color| {
        _ = try w.write("\x1b[");
        try color.writeFgCode(w);
        _ = try w.write("m");
    }
    if (self.bg_color) |color| {
        _ = try w.write("\x1b[");
        try color.writeBgCode(w);
        _ = try w.write("m");
    }

    _ = try w.write(self.buffer);
    _ = try w.write("\x1b[0m");
}

pub fn written(self: Self, allocator: std.mem.Allocator) ![]u8 {
    var w: Io.Writer.Allocating = try .initCapacity(allocator, self.buffer.len);
    defer w.deinit();

    try self.write(&w.writer);

    return try w.toOwnedSlice();
}

pub fn format(self: Self, writer: *Io.Writer) Io.Writer.Error!void {
    try self.write(writer);
}
