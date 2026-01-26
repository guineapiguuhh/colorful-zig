pub const Color = @import("color.zig").Color;
pub const TextStyle = @import("text_style.zig").TextStyle;
pub const AnsiText = @import("AnsiText.zig");

pub const PaintOptions = struct {
    fg_color: ?Color = null,
    bg_color: ?Color = null,
    text_styles: []const TextStyle = &.{},
};

pub fn paint(buffer: []const u8, options: PaintOptions) AnsiText {
    var text = AnsiText.from(buffer);
    text.bg_color = options.bg_color;
    text.fg_color = options.fg_color;
    text.text_styles = options.text_styles;
    return text;
}
