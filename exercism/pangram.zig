const assert = @import("std").debug.assert;
const std = @import("std");
pub fn isPangram(str: []const u8) bool {
    var seen: u26 = 0;
    for (str) |c| {
        var bit: u26 = @as(u26, 1);
        switch (c) {
            'a'...'z' => bit = bit << @intCast(c - 'a'),
            'A'...'Z' => bit = bit << @intCast(c - 'A'),
            '0'...'9' => continue,
            ' ', '_', '"' => continue,
            else => return false,
        }
        seen |= bit;
        if (std.math.maxInt(u26) == seen) {
            return true;
        }
    }

    return std.math.maxInt(u26) == seen;
}

pub fn main() void {
    assert(isPangram("ABCDEFGHIJKLMNOPQRSTUVWXYZ"));
    assert(isPangram("abcdefghijklmnopqrstuvwxyz"));
    assert(isPangram(" A bcdefghijk Lmnopqrs Tuvwxyz"));
    assert(isPangram("The quick brown fox jumps over the lazy dog"));
    assert(!isPangram("A quick brown fox jumps over the lazy dog"));
}
