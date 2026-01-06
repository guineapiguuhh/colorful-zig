pub const Color = @import("color.zig").Color;
pub const Style = @import("style.zig").Style;
pub const AnsiText = @import("AnsiText.zig");

pub const PaintOptions = struct {
    fg_color: ?Color = null,
    bg_color: ?Color = null,
    styles: []const Style = &.{},
};

pub fn paint(buffer: []const u8, options: PaintOptions) AnsiText {
    var text = AnsiText.from(buffer);
    text.bg_color = options.bg_color;
    text.fg_color = options.fg_color;
    text.styles = options.styles;
    return text;
}
