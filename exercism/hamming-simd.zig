const assert = @import("std").debug.assert;
const std = @import("std");
pub const DnaError = error{ EmptyDnaStrands, UnequalDnaStrands };

pub fn compute(first: []const u8, second: []const u8) DnaError!usize {
    if (first.len == 0 or second.len == 0) {
        return DnaError.EmptyDnaStrands;
    }

    if (first.len != second.len) {
        return DnaError.UnequalDnaStrands;
    }

    var total: usize = 0;
    var offset: usize = 0;
    var remaining: usize = first.len;

    // Process full 64-element batches in a loop
    while (remaining >= 64) {
        total += compute_b(64, usize, first[offset .. offset + 64], second[offset .. offset + 64]);
        offset += 64;
        remaining -= 64;
    }

    // Process remaining power-of-2 batches: 32, 16, 8, 4, 2, 1
    inline for ([_]u32{ 32, 16, 8, 4, 2, 1 }) |batch_size| {
        if (remaining >= batch_size) {
            total += compute_b(batch_size, usize, first[offset .. offset + batch_size], second[offset .. offset + batch_size]);
            offset += batch_size;
            remaining -= batch_size;
        }
    }

    return total;
}

pub fn compute_b(comptime batch: u32, comptime ResultElem: type, first: []const u8, second: []const u8) usize {
    const a: @Vector(batch, u8) = first[0..batch].*;
    const b: @Vector(batch, u8) = second[0..batch].*;
    const e = a ^ b;
    const z = @as(@Vector(batch, u8), @splat(0));

    const r = @select(
        ResultElem,
        e == z,
        @as(@Vector(batch, ResultElem), @splat(0)),
        @as(@Vector(batch, ResultElem), @splat(1)),
    );
    return @reduce(.Add, r);
}

pub fn main() void {
    // Test length 4
    assert((compute("AGCT", "AGCB") catch unreachable) == 1);
    assert((compute("QGCT", "AGCB") catch unreachable) == 2);

    // Test length 5 (splits into batch 4 + batch 1)
    assert((compute("AGCTA", "AGCBB") catch unreachable) == 2);

    // Test identical strings
    assert((compute("GAGCCTACTAACGGGAT", "GAGCCTACTAACGGGAT") catch unreachable) == 0);

    // Test non-matching long string
    assert((compute("GAGCCTACTAACGGGAT", "CATCGTAATGACGGCCT") catch unreachable) == 7);
}
