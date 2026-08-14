const assert = @import("std").debug.assert;
const std = @import("std");
pub fn reverse(buffer: []u8, s: []const u8) []u8 {
    for (0..s.len) |i| {
        buffer[i] = s[s.len - 1 - i];
    }
    return buffer[0..s.len];
}

pub fn main() void {
    const buffer: [32]u8 = undefined;
    assert(std.mem.eql(u8, reverse(&buffer, "asd"), "dsa"));
}
