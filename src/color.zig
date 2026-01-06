pub const Color = union(enum) {
    ansi_color: AnsiColor,
    rgb_color: RGBColor,

    /// equivalent to .{ .ansi_color = color }
    pub fn ansi(color: AnsiColor) Color {
        return .{ .ansi_color = color };
    }

    /// equivalent to .{ .ansi_color = @enumFromInt(color) }
    pub fn int(color: u8) Color {
        return .{ .ansi_color = @enumFromInt(color) };
    }

    /// equivalent to .{ .rgb_color = .init(r, g, b) }
    pub fn rgb(r: u8, g: u8, b: u8) Color {
        return .{ .rgb_color = .init(r, g, b) };
    }
};

pub const AnsiColor = enum(u8) {
    black = 0,
    red,
    green,
    yellow,
    blue,
    purple,
    cyan,
    white,

    gray = 8,
    bright_red,
    bright_green,
    bright_yellow,
    bright_blue,
    bright_purple,
    bright_cyan,
    bright_white,

    _,
};

pub const RGBColor = struct {
    r: u8,
    g: u8,
    b: u8,

    pub fn init(r: u8, g: u8, b: u8) RGBColor {
        return .{
            .r = r,
            .g = g,
            .b = b,
        };
    }
};
