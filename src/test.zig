const colorful = @import("root.zig");
const Color = colorful.Color;
const TextStyle = colorful.TextStyle;

const std = @import("std");
const allocator = std.testing.allocator;

inline fn expectColorFg(color: Color, expected: []const u8) !void {
    const text = colorful.paint(
        "color",
        .{ .fg_color = color },
    );
    const str = try text.written(allocator);
    defer allocator.free(str);
    try std.testing.expectEqualStrings(
        expected,
        str,
    );
}

inline fn expectColorBg(color: Color, expected: []const u8) !void {
    const text = colorful.paint(
        "color",
        .{ .bg_color = color },
    );
    const str = try text.written(allocator);
    defer allocator.free(str);
    try std.testing.expectEqualStrings(
        expected,
        str,
    );
}

inline fn expectStyle(style: TextStyle, expected: []const u8) !void {
    const text = colorful.paint(
        "style",
        .{ .text_styles = &.{style} },
    );
    const str = try text.written(allocator);
    defer allocator.free(str);
    try std.testing.expectEqualStrings(
        expected,
        str,
    );
}

test "styles" {
    try expectStyle(
        .bold,
        "\x1b[1mstyle\x1b[0m",
    );
    try expectStyle(
        .dimmed,
        "\x1b[2mstyle\x1b[0m",
    );
    try expectStyle(
        .italic,
        "\x1b[3mstyle\x1b[0m",
    );
    try expectStyle(
        .underline,
        "\x1b[4mstyle\x1b[0m",
    );
    try expectStyle(
        .blink,
        "\x1b[5mstyle\x1b[0m",
    );
    try expectStyle(
        .reversed,
        "\x1b[7mstyle\x1b[0m",
    );
    try expectStyle(
        .hidden,
        "\x1b[8mstyle\x1b[0m",
    );
    try expectStyle(
        .strikethrough,
        "\x1b[9mstyle\x1b[0m",
    );
}

test "foreground colors" {
    try expectColorFg(
        .Black,
        "\x1b[30mcolor\x1b[0m",
    );
    try expectColorFg(
        .Red,
        "\x1b[31mcolor\x1b[0m",
    );
    try expectColorFg(
        .Green,
        "\x1b[32mcolor\x1b[0m",
    );
    try expectColorFg(
        .Yellow,
        "\x1b[33mcolor\x1b[0m",
    );
    try expectColorFg(
        .Blue,
        "\x1b[34mcolor\x1b[0m",
    );
    try expectColorFg(
        .Purple,
        "\x1b[35mcolor\x1b[0m",
    );
    try expectColorFg(
        .Cyan,
        "\x1b[36mcolor\x1b[0m",
    );
    try expectColorFg(
        .White,
        "\x1b[37mcolor\x1b[0m",
    );
}

test "background colors" {
    try expectColorBg(
        .Black,
        "\x1b[40mcolor\x1b[0m",
    );
    try expectColorBg(
        .Red,
        "\x1b[41mcolor\x1b[0m",
    );
    try expectColorBg(
        .Green,
        "\x1b[42mcolor\x1b[0m",
    );
    try expectColorBg(
        .Yellow,
        "\x1b[43mcolor\x1b[0m",
    );
    try expectColorBg(
        .Blue,
        "\x1b[44mcolor\x1b[0m",
    );
    try expectColorBg(
        .Purple,
        "\x1b[45mcolor\x1b[0m",
    );
    try expectColorBg(
        .Cyan,
        "\x1b[46mcolor\x1b[0m",
    );
    try expectColorBg(
        .White,
        "\x1b[47mcolor\x1b[0m",
    );
}

test "custom foreground ccolor" {
    try expectColorFg(
        .{ .rgb = .{ .r = 255, .g = 0, .b = 0 } },
        "\x1b[38;2;255;0;0mcolor\x1b[0m",
    );
    try expectColorFg(
        .{ .rgb = .{ .r = 0, .g = 255, .b = 0 } },
        "\x1b[38;2;0;255;0mcolor\x1b[0m",
    );
    try expectColorFg(
        .{ .rgb = .{ .r = 0, .g = 0, .b = 255 } },
        "\x1b[38;2;0;0;255mcolor\x1b[0m",
    );
}

test "custom background colors" {
    try expectColorBg(
        .{ .rgb = .{ .r = 255, .g = 0, .b = 0 } },
        "\x1b[48;2;255;0;0mcolor\x1b[0m",
    );
    try expectColorBg(
        .{ .rgb = .{ .r = 0, .g = 255, .b = 0 } },
        "\x1b[48;2;0;255;0mcolor\x1b[0m",
    );
    try expectColorBg(
        .{ .rgb = .{ .r = 0, .g = 0, .b = 255 } },
        "\x1b[48;2;0;0;255mcolor\x1b[0m",
    );
}
