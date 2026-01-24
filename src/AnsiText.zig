const std = @import("std");
const Io = std.Io;
const Color = @import("color.zig").Color;
const Style = @import("style.zig").Style;

const Self = @This();

buffer: []const u8,

bg_color: ?Color = null,
fg_color: ?Color = null,
styles: []const Style = &.{},

pub fn from(buffer: []const u8) Self {
    return .{ .buffer = buffer };
}

pub fn clear(self: *Self) void {
    self.bg_color = null;
    self.fg_color = null;
    self.styles = &.{};
}

pub fn write(self: Self, w: *Io.Writer) Io.Writer.Error!void {
    for (self.styles) |style| {
        try style.write(w);
    }

    try if (self.fg_color) |color|
        color.writeAsFg(w);

    try if (self.bg_color) |color|
        color.writeAsBg(w);

    _ = try w.write(self.buffer);
    try Style.reset.write(w);
}

pub fn written(self: Self, allocator: std.mem.Allocator) ![]const u8 {
    var w: Io.Writer.Allocating = try .initCapacity(allocator, self.buffer.len);
    defer w.deinit();

    try self.write(&w.writer);

    return try w.toOwnedSlice();
}

pub fn format(self: Self, writer: *Io.Writer) Io.Writer.Error!void {
    try self.write(writer);
}
