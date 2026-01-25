const colorful = @import("root.zig");
const Color = colorful.Color;
const Style = colorful.Style;

const std = @import("std");
const allocator = std.testing.allocator;

inline fn expectColorFg(color: Color, actual_string: []const u8) !void {
    const text = colorful.paint(
        switch (color) {
            .rgb_color => "custom",
            .ansi_color => |x| @tagName(x),
        },
        .{ .fg_color = color },
    );
    const str = try text.written(allocator);
    defer allocator.free(str);
    try std.testing.expectEqualStrings(
        str,
        actual_string,
    );
}

inline fn expectColorBg(color: Color, actual_string: []const u8) !void {
    const text = colorful.paint(
        switch (color) {
            .rgb_color => "custom",
            .ansi_color => |x| @tagName(x),
        },
        .{ .bg_color = color },
    );
    const str = try text.written(allocator);
    defer allocator.free(str);
    try std.testing.expectEqualStrings(
        str,
        actual_string,
    );
}

inline fn expectStyle(style: Style, actual_string: []const u8) !void {
    const text = colorful.paint(
        @tagName(style),
        .{ .styles = &.{style} },
    );
    const str = try text.written(allocator);
    defer allocator.free(str);
    try std.testing.expectEqualStrings(
        str,
        actual_string,
    );
}

test "styles" {
    try expectStyle(
        .bold,
        "\x1b[1mbold\x1b[0m",
    );
    try expectStyle(
        .dimmed,
        "\x1b[2mdimmed\x1b[0m",
    );
    try expectStyle(
        .italic,
        "\x1b[3mitalic\x1b[0m",
    );
    try expectStyle(
        .underline,
        "\x1b[4munderline\x1b[0m",
    );
    try expectStyle(
        .blink,
        "\x1b[5mblink\x1b[0m",
    );
    try expectStyle(
        .reversed,
        "\x1b[7mreversed\x1b[0m",
    );
    try expectStyle(
        .hidden,
        "\x1b[8mhidden\x1b[0m",
    );
    try expectStyle(
        .strikethrough,
        "\x1b[9mstrikethrough\x1b[0m",
    );

    try expectStyle(
        .reset,
        "\x1b[0mreset\x1b[0m",
    );
}

test "foreground colors" {
    try expectColorFg(
        .{ .ansi_color = .black },
        "\x1b[38;5;0mblack\x1b[0m",
    );
    try expectColorFg(
        .{ .ansi_color = .red },
        "\x1b[38;5;1mred\x1b[0m",
    );
    try expectColorFg(
        .{ .ansi_color = .green },
        "\x1b[38;5;2mgreen\x1b[0m",
    );
    try expectColorFg(
        .{ .ansi_color = .yellow },
        "\x1b[38;5;3myellow\x1b[0m",
    );
    try expectColorFg(
        .{ .ansi_color = .blue },
        "\x1b[38;5;4mblue\x1b[0m",
    );
    try expectColorFg(
        .{ .ansi_color = .purple },
        "\x1b[38;5;5mpurple\x1b[0m",
    );
    try expectColorFg(
        .{ .ansi_color = .cyan },
        "\x1b[38;5;6mcyan\x1b[0m",
    );
    try expectColorFg(
        .{ .ansi_color = .white },
        "\x1b[38;5;7mwhite\x1b[0m",
    );

    try expectColorFg(
        .{ .ansi_color = .gray },
        "\x1b[38;5;8mgray\x1b[0m",
    );
    try expectColorFg(
        .{ .ansi_color = .bright_red },
        "\x1b[38;5;9mbright_red\x1b[0m",
    );
    try expectColorFg(
        .{ .ansi_color = .bright_green },
        "\x1b[38;5;10mbright_green\x1b[0m",
    );
    try expectColorFg(
        .{ .ansi_color = .bright_yellow },
        "\x1b[38;5;11mbright_yellow\x1b[0m",
    );
    try expectColorFg(
        .{ .ansi_color = .bright_blue },
        "\x1b[38;5;12mbright_blue\x1b[0m",
    );
    try expectColorFg(
        .{ .ansi_color = .bright_purple },
        "\x1b[38;5;13mbright_purple\x1b[0m",
    );
    try expectColorFg(
        .{ .ansi_color = .bright_cyan },
        "\x1b[38;5;14mbright_cyan\x1b[0m",
    );
    try expectColorFg(
        .{ .ansi_color = .bright_white },
        "\x1b[38;5;15mbright_white\x1b[0m",
    );
}

test "background colors" {
    try expectColorBg(
        .{ .ansi_color = .black },
        "\x1b[48;5;0mblack\x1b[0m",
    );
    try expectColorBg(
        .{ .ansi_color = .red },
        "\x1b[48;5;1mred\x1b[0m",
    );
    try expectColorBg(
        .{ .ansi_color = .green },
        "\x1b[48;5;2mgreen\x1b[0m",
    );
    try expectColorBg(
        .{ .ansi_color = .yellow },
        "\x1b[48;5;3myellow\x1b[0m",
    );
    try expectColorBg(
        .{ .ansi_color = .blue },
        "\x1b[48;5;4mblue\x1b[0m",
    );
    try expectColorBg(
        .{ .ansi_color = .purple },
        "\x1b[48;5;5mpurple\x1b[0m",
    );
    try expectColorBg(
        .{ .ansi_color = .cyan },
        "\x1b[48;5;6mcyan\x1b[0m",
    );
    try expectColorBg(
        .{ .ansi_color = .white },
        "\x1b[48;5;7mwhite\x1b[0m",
    );

    try expectColorBg(
        .{ .ansi_color = .gray },
        "\x1b[48;5;8mgray\x1b[0m",
    );
    try expectColorBg(
        .{ .ansi_color = .bright_red },
        "\x1b[48;5;9mbright_red\x1b[0m",
    );
    try expectColorBg(
        .{ .ansi_color = .bright_green },
        "\x1b[48;5;10mbright_green\x1b[0m",
    );
    try expectColorBg(
        .{ .ansi_color = .bright_yellow },
        "\x1b[48;5;11mbright_yellow\x1b[0m",
    );
    try expectColorBg(
        .{ .ansi_color = .bright_blue },
        "\x1b[48;5;12mbright_blue\x1b[0m",
    );
    try expectColorBg(
        .{ .ansi_color = .bright_purple },
        "\x1b[48;5;13mbright_purple\x1b[0m",
    );
    try expectColorBg(
        .{ .ansi_color = .bright_cyan },
        "\x1b[48;5;14mbright_cyan\x1b[0m",
    );
    try expectColorBg(
        .{ .ansi_color = .bright_white },
        "\x1b[48;5;15mbright_white\x1b[0m",
    );
}

test "custom foreground colors" {
    try expectColorFg(
        .{ .rgb_color = .init(255, 0, 0) },
        "\x1b[38;2;255;0;0mcustom\x1b[0m",
    );
    try expectColorFg(
        .{ .rgb_color = .init(0, 255, 0) },
        "\x1b[38;2;0;255;0mcustom\x1b[0m",
    );
    try expectColorFg(
        .{ .rgb_color = .init(0, 0, 255) },
        "\x1b[38;2;0;0;255mcustom\x1b[0m",
    );
}

test "custom background colors" {
    try expectColorBg(
        .{ .rgb_color = .init(255, 0, 0) },
        "\x1b[48;2;255;0;0mcustom\x1b[0m",
    );
    try expectColorBg(
        .{ .rgb_color = .init(0, 255, 0) },
        "\x1b[48;2;0;255;0mcustom\x1b[0m",
    );
    try expectColorBg(
        .{ .rgb_color = .init(0, 0, 255) },
        "\x1b[48;2;0;0;255mcustom\x1b[0m",
    );
}
