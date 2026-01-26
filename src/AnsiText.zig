const std = @import("std");
const Io = std.Io;
const Color = @import("color.zig").Color;
const Style = @import("Style.zig");

const Self = @This();

buffer: []const u8,
style: Style = .{},

pub fn from(buffer: []const u8) Self {
    return .{ .buffer = buffer };
}

pub fn bg(self: Self, color: Color) Self {
    var style = self.style;
    style.bg_color = color;
    return .{ .buffer = self.buffer, .style = style };
}

pub fn fg(self: Self, color: Color) Self {
    var style = self.style;
    style.fg_color = color;
    return .{ .buffer = self.buffer, .style = style };
}

pub fn bold(self: Self) Self {
    var style = self.style;
    style.is_bold = true;
    return .{ .buffer = self.buffer, .style = style };
}

pub fn dimmed(self: Self) Self {
    var style = self.style;
    style.is_dimmed = true;
    return .{ .buffer = self.buffer, .style = style };
}

pub fn italic(self: Self) Self {
    var style = self.style;
    style.is_italic = true;
    return .{ .buffer = self.buffer, .style = style };
}

pub fn strikethrough(self: Self) Self {
    var style = self.style;
    style.is_strikethrough = true;
    return .{ .buffer = self.buffer, .style = style };
}

pub fn blink(self: Self) Self {
    var style = self.style;
    style.is_blink = true;
    return .{ .buffer = self.buffer, .style = style };
}

pub fn hidden(self: Self) Self {
    var style = self.style;
    style.is_hidden = true;
    return .{ .buffer = self.buffer, .style = style };
}

pub fn reversed(self: Self) Self {
    var style = self.style;
    style.is_reversed = true;
    return .{ .buffer = self.buffer, .style = style };
}

pub fn underline(self: Self) Self {
    var style = self.style;
    style.is_underline = true;
    return .{ .buffer = self.buffer, .style = style };
}

pub fn write(self: Self, w: *Io.Writer) Io.Writer.Error!void {
    const style: *Style = @constCast(&self.style);
    inline for (1.., [_]bool{
        style.is_bold,
        style.is_dimmed,
        style.is_italic,
        style.is_underline,
        style.is_blink,
        style.is_reversed,
        style.is_hidden,
        style.is_strikethrough,
    }) |i, value| if (value) {
        _ = try w.write("\x1b[");
        try w.print("{}", .{
            comptime if (i > 5)
                i + 1
            else
                i,
        });
        _ = try w.write("m");
    };

    if (style.bg_color) |color| {
        _ = try w.write("\x1b[");
        try color.writeBgCode(w);
        _ = try w.write("m");
    }

    if (style.fg_color) |color| {
        _ = try w.write("\x1b[");
        try color.writeFgCode(w);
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
