const Color = @import("color.zig").Color;
const AnsiText = @import("AnsiText.zig");

const Self = @This();

fg_color: ?Color = null,
bg_color: ?Color = null,

is_bold: bool = false,
is_dimmed: bool = false,
is_italic: bool = false,
is_underline: bool = false,
is_blink: bool = false,
is_reversed: bool = false,
is_hidden: bool = false,
is_strikethrough: bool = false,

pub fn is_empty(self: Self) bool {
    return self.bg_color == null and self.fg_color == null and !self.is_bold and !self.is_dimmed and !self.is_italic and !self.is_underline and !self.is_blink and !self.is_reversed and !self.is_hidden and !self.is_strikethrough;
}

pub fn clear(self: *Self) void {
    self.fg_color = false;
    self.bg_color = false;

    self.is_bold = false;
    self.is_dimmed = false;
    self.is_italic = false;
    self.is_underline = false;
    self.is_blink = false;
    self.is_reversed = false;
    self.is_hidden = false;
    self.is_strikethrough = false;
}

pub fn paint(self: Self, buffer: []const u8) AnsiText {
    var text = AnsiText.from(buffer);
    text.style = self;
    return text;
}
