const std = @import("std");
const Io = std.Io;
const Color = @import("color.zig").Color;
const Style = @import("Style.zig");

const Self = @This();

pub const default: Self = .{ .buffer = "" };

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

pub fn writePrefix(self: Self, w: *Io.Writer) Io.Writer.Error!bool {
    var write_something = false;
    if (self.style.is_empty()) {
        return false;
    }
    _ = try w.write("\x1b[");
    inline for (1.., [_]bool{
        self.style.is_bold,
        self.style.is_dimmed,
        self.style.is_italic,
        self.style.is_underline,
        self.style.is_blink,
        self.style.is_reversed,
        self.style.is_hidden,
        self.style.is_strikethrough,
    }) |i, value| if (value) {
        if (write_something) _ = try w.write(";");
        write_something = true;
        try w.print("{}", .{
            comptime if (i > 5)
                i + 1
            else
                i,
        });
    };

    if (self.style.bg_color) |color| {
        if (write_something) _ = try w.write(";");
        write_something = true;
        try color.writeBgCode(w);
    }

    if (self.style.fg_color) |color| {
        if (write_something) _ = try w.write(";");
        write_something = true;
        try color.writeFgCode(w);
    }
    if (write_something) _ = try w.write("m");
    return write_something;
}

pub fn writeSuffix(self: Self, w: *Io.Writer) Io.Writer.Error!void {
    _ = self;
    _ = try w.write("\x1b[0m");
}

pub fn write(self: Self, w: *Io.Writer) Io.Writer.Error!void {
    const some = try self.writePrefix(w);
    _ = try w.write(self.buffer);
    if (some) try self.writeSuffix(w);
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
