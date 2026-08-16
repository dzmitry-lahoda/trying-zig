const assert = @import("std").debug.assert;
pub fn isIsogram(str: []const u8) bool {
    var seen: u26 = 0;
    for (str) |c| {
        var index = c;
        if (c >= 'A' and c <= 'Z') {
            index = c - 'A';
        } else if (c >= 'a' and c <= 'z') {
            index = c - 'a';
        } else {
            continue;
        }
        const s: u5 = @intCast(index);

        const bit = @as(u26, 1) << s;
        if ((seen & bit) != 0) {
            return false;
        }
        seen |= bit;
    }
    return true;
}

pub fn main() void {
    assert(isIsogram("isogram"));
    assert(!isIsogram("isograms"));
    assert(isIsogram("six-year-old"));
    assert(!isIsogram("Alphabet"));
    return;
}
