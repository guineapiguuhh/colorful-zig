const std = @import("std");
const Color = @import("color.zig").Color;
const AnsiText = @import("AnsiText.zig");
const Style = @import("Style.zig");

test "empty style" {
    try std.testing.expect(!(Style{ .is_italic = true }).is_empty());
    try std.testing.expect((Style{}).is_empty());
}

test "none" {
    try std.testing.expectFmt("", "{f}", .{AnsiText.default});
    try std.testing.expectFmt("none", "{f}", .{AnsiText.from("none")});
}

test "style paint" {
    try std.testing.expectFmt("\x1b[3mstyle\x1b[0m", "{f}", .{
        (Style{ .is_italic = true }).paint("style"),
    });
    try std.testing.expectFmt("\x1b[1mstyle\x1b[0m", "{f}", .{
        (Style{ .is_bold = true }).paint("style"),
    });
}

test "color paint" {
    try std.testing.expectFmt("\x1b[31mcolor\x1b[0m", "{f}", .{
        Color.paintAsFg(.red, "color"),
    });
    try std.testing.expectFmt("\x1b[41mcolor\x1b[0m", "{f}", .{
        Color.paintAsBg(.red, "color"),
    });
}

test "text styles" {
    try std.testing.expectFmt("\x1b[1mtext_style\x1b[0m", "{f}", .{
        AnsiText
            .from("text_style")
            .bold(),
    });
    try std.testing.expectFmt("\x1b[2mtext_style\x1b[0m", "{f}", .{
        AnsiText
            .from("text_style")
            .dimmed(),
    });
    try std.testing.expectFmt("\x1b[3mtext_style\x1b[0m", "{f}", .{
        AnsiText
            .from("text_style")
            .italic(),
    });
    try std.testing.expectFmt("\x1b[4mtext_style\x1b[0m", "{f}", .{
        AnsiText
            .from("text_style")
            .underline(),
    });
    try std.testing.expectFmt("\x1b[5mtext_style\x1b[0m", "{f}", .{
        AnsiText
            .from("text_style")
            .blink(),
    });
    try std.testing.expectFmt("\x1b[7mtext_style\x1b[0m", "{f}", .{
        AnsiText
            .from("text_style")
            .reversed(),
    });
    try std.testing.expectFmt("\x1b[8mtext_style\x1b[0m", "{f}", .{
        AnsiText
            .from("text_style")
            .hidden(),
    });
    try std.testing.expectFmt("\x1b[9mtext_style\x1b[0m", "{f}", .{
        AnsiText
            .from("text_style")
            .strikethrough(),
    });
}

test "foreground colors" {
    try std.testing.expectFmt("\x1b[30mfg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("fg_color")
            .fg(.black),
    });
    try std.testing.expectFmt("\x1b[31mfg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("fg_color")
            .fg(.red),
    });
    try std.testing.expectFmt("\x1b[32mfg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("fg_color")
            .fg(.green),
    });
    try std.testing.expectFmt("\x1b[33mfg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("fg_color")
            .fg(.yellow),
    });
    try std.testing.expectFmt("\x1b[34mfg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("fg_color")
            .fg(.blue),
    });
    try std.testing.expectFmt("\x1b[35mfg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("fg_color")
            .fg(.purple),
    });
    try std.testing.expectFmt("\x1b[36mfg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("fg_color")
            .fg(.cyan),
    });
    try std.testing.expectFmt("\x1b[37mfg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("fg_color")
            .fg(.white),
    });
}

test "background colors" {
    try std.testing.expectFmt("\x1b[40mbg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("bg_color")
            .bg(.black),
    });
    try std.testing.expectFmt("\x1b[41mbg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("bg_color")
            .bg(.red),
    });
    try std.testing.expectFmt("\x1b[42mbg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("bg_color")
            .bg(.green),
    });
    try std.testing.expectFmt("\x1b[43mbg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("bg_color")
            .bg(.yellow),
    });
    try std.testing.expectFmt("\x1b[44mbg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("bg_color")
            .bg(.blue),
    });
    try std.testing.expectFmt("\x1b[45mbg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("bg_color")
            .bg(.purple),
    });
    try std.testing.expectFmt("\x1b[46mbg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("bg_color")
            .bg(.cyan),
    });
    try std.testing.expectFmt("\x1b[47mbg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("bg_color")
            .bg(.white),
    });
}

test "custom foreground colors" {
    try std.testing.expectFmt("\x1b[38;2;255;0;0mfg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("fg_color")
            .fg(.{ .rgb = .init(255, 0, 0) }),
    });
    try std.testing.expectFmt("\x1b[38;2;0;255;0mfg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("fg_color")
            .fg(.{ .rgb = .init(0, 255, 0) }),
    });
    try std.testing.expectFmt("\x1b[38;2;0;0;255mfg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("fg_color")
            .fg(.{ .rgb = .init(0, 0, 255) }),
    });
}

test "custom background colors" {
    try std.testing.expectFmt("\x1b[48;2;255;0;0mbg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("bg_color")
            .bg(.{ .rgb = .init(255, 0, 0) }),
    });
    try std.testing.expectFmt("\x1b[48;2;0;255;0mbg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("bg_color")
            .bg(.{ .rgb = .init(0, 255, 0) }),
    });
    try std.testing.expectFmt("\x1b[48;2;0;0;255mbg_color\x1b[0m", "{f}", .{
        AnsiText
            .from("bg_color")
            .bg(.{ .rgb = .init(0, 0, 255) }),
    });
}
