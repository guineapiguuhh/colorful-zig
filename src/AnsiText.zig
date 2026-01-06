const std = @import("std");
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

pub fn format(
    self: Self,
    writer: *std.Io.Writer,
) std.Io.Writer.Error!void {
    for (self.styles) |style| {
        try writer.print("\x1b[{}m", .{@intFromEnum(style)});
    }

    if (self.bg_color) |unwraped| try switch (unwraped) {
        .ansi_color => |color| writer.print("\x1b[48;5;{}m", .{@intFromEnum(color)}),
        .rgb_color => |color| writer.print("\x1b[48;2;{};{};{}m", .{ color.r, color.g, color.b }),
    };

    if (self.fg_color) |unwraped| try switch (unwraped) {
        .ansi_color => |color| writer.print("\x1b[38;5;{}m", .{@intFromEnum(color)}),
        .rgb_color => |color| writer.print("\x1b[38;2;{};{};{}m", .{ color.r, color.g, color.b }),
    };

    try writer.print("{s}\x1b[0m", .{self.buffer});
    try writer.flush();
}
