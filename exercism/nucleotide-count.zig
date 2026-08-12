const assert = @import("std").debug.assert;

pub const NucleotideError = error{Invalid};

pub const Counts = struct {
    a: u32,
    c: u32,
    g: u32,
    t: u32,
};

pub fn countNucleotides(s: []const u8) NucleotideError!Counts {
    var counts = Counts{ .a = 0, .c = 0, .g = 0, .t = 0 };
    for (s) |c| {
        switch (c) {
            'A' => counts.a += 1,
            'C' => counts.c += 1,
            'G' => counts.g += 1,
            'T' => counts.t += 1,
            else => return NucleotideError.Invalid,
        }
    }
    return counts;
}

pub fn main() !void {
    const x = try countNucleotides("AC");
    assert(x.a == 1);
    assert(x.c == 1);
    assert(x.t == 0);
    const y = try countNucleotides("TTTTTT");
    assert(y.t == 6);
    const z = countNucleotides("AXC");
    assert(z == NucleotideError.Invalid);
}
