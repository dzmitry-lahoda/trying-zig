const std = @import("std");
pub fn hello() []const u8 {
    return "Hello, World!";
}

pub fn main() void {
    const greeting = hello();
    std.debug.print("{s}\n", .{greeting});
}
