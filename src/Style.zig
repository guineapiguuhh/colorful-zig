const Color = @import("color.zig").Color;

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
