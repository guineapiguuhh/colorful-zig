const std = @import("std");
const Color = @import("color.zig").Color;
const AnsiText = @import("AnsiText.zig");

const allocator = std.testing.allocator;

inline fn expectFgColor(color: Color, expected: []const u8) !void {
    const actual = try AnsiText.from("fg_color")
        .fg(color)
        .written(allocator);
    defer allocator.free(actual);
    try std.testing.expectEqualStrings(expected, actual);
}

inline fn expectBgColor(color: Color, expected: []const u8) !void {
    const actual = try AnsiText.from("bg_color")
        .bg(color)
        .written(allocator);
    defer allocator.free(actual);
    try std.testing.expectEqualStrings(expected, actual);
}

inline fn exceptTextStyle(style: u8, expected: []const u8) !void {
    const text = "text_style";
    const actual = try switch (style) {
        0 => AnsiText.from(comptime text).bold(),
        1 => AnsiText.from(comptime text).dimmed(),
        2 => AnsiText.from(comptime text).italic(),
        3 => AnsiText.from(comptime text).underline(),
        4 => AnsiText.from(comptime text).blink(),
        5 => AnsiText.from(comptime text).reversed(),
        6 => AnsiText.from(comptime text).hidden(),
        7 => AnsiText.from(comptime text).strikethrough(),
        else => @panic("invalid style!"),
    }.written(allocator);
    defer allocator.free(actual);
    try std.testing.expectEqualStrings(expected, actual);
}

test "text styles" {
    try exceptTextStyle(0, "\x1b[1m" ++ "text_style" ++ "\x1b[0m"); // bold
    try exceptTextStyle(1, "\x1b[2m" ++ "text_style" ++ "\x1b[0m"); // dimmed
    try exceptTextStyle(2, "\x1b[3m" ++ "text_style" ++ "\x1b[0m"); // italic
    try exceptTextStyle(3, "\x1b[4m" ++ "text_style" ++ "\x1b[0m"); // underline
    try exceptTextStyle(4, "\x1b[5m" ++ "text_style" ++ "\x1b[0m"); // blink
    try exceptTextStyle(5, "\x1b[7m" ++ "text_style" ++ "\x1b[0m"); // reversed
    try exceptTextStyle(6, "\x1b[8m" ++ "text_style" ++ "\x1b[0m"); // hidden
    try exceptTextStyle(7, "\x1b[9m" ++ "text_style" ++ "\x1b[0m"); // strikethrough
}

test "foreground colors" {
    try expectFgColor(.black, "\x1b[30m" ++ "fg_color" ++ "\x1b[0m");
    try expectFgColor(.red, "\x1b[31m" ++ "fg_color" ++ "\x1b[0m");
    try expectFgColor(.green, "\x1b[32m" ++ "fg_color" ++ "\x1b[0m");
    try expectFgColor(.yellow, "\x1b[33m" ++ "fg_color" ++ "\x1b[0m");
    try expectFgColor(.blue, "\x1b[34m" ++ "fg_color" ++ "\x1b[0m");
    try expectFgColor(.purple, "\x1b[35m" ++ "fg_color" ++ "\x1b[0m");
    try expectFgColor(.cyan, "\x1b[36m" ++ "fg_color" ++ "\x1b[0m");
    try expectFgColor(.white, "\x1b[37m" ++ "fg_color" ++ "\x1b[0m");
}

test "background colors" {
    try expectBgColor(.black, "\x1b[40m" ++ "bg_color" ++ "\x1b[0m");
    try expectBgColor(.red, "\x1b[41m" ++ "bg_color" ++ "\x1b[0m");
    try expectBgColor(.green, "\x1b[42m" ++ "bg_color" ++ "\x1b[0m");
    try expectBgColor(.yellow, "\x1b[43m" ++ "bg_color" ++ "\x1b[0m");
    try expectBgColor(.blue, "\x1b[44m" ++ "bg_color" ++ "\x1b[0m");
    try expectBgColor(.purple, "\x1b[45m" ++ "bg_color" ++ "\x1b[0m");
    try expectBgColor(.cyan, "\x1b[46m" ++ "bg_color" ++ "\x1b[0m");
    try expectBgColor(.white, "\x1b[47m" ++ "bg_color" ++ "\x1b[0m");
}

test "custom foreground colors" {
    try expectFgColor(
        .{ .rgb = .init(255, 0, 0) },
        "\x1b[38;2;255;0;0m" ++ "fg_color" ++ "\x1b[0m",
    );
    try expectFgColor(
        .{ .rgb = .init(0, 255, 0) },
        "\x1b[38;2;0;255;0m" ++ "fg_color" ++ "\x1b[0m",
    );
    try expectFgColor(
        .{ .rgb = .init(0, 0, 255) },
        "\x1b[38;2;0;0;255m" ++ "fg_color" ++ "\x1b[0m",
    );
}

test "custom background colors" {
    try expectBgColor(
        .{ .rgb = .init(255, 0, 0) },
        "\x1b[48;2;255;0;0m" ++ "bg_color" ++ "\x1b[0m",
    );
    try expectBgColor(
        .{ .rgb = .init(0, 255, 0) },
        "\x1b[48;2;0;255;0m" ++ "bg_color" ++ "\x1b[0m",
    );
    try expectBgColor(
        .{ .rgb = .init(0, 0, 255) },
        "\x1b[48;2;0;0;255m" ++ "bg_color" ++ "\x1b[0m",
    );
}
