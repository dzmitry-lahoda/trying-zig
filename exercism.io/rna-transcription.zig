const std = @import("std");
const mem = std.mem;

pub fn toRna(allocator: mem.Allocator, dna: []const u8) mem.Allocator.Error![]u8 {
    var rna = try allocator.alloc(u8, dna.len);
    for (dna, 0..) |nucleotide, index| {
        rna[index] = switch (nucleotide) {
            'G' => 'C',
            'C' => 'G',
            'T' => 'A',
            'A' => 'U',
            else => unreachable,
        };
    }
    return rna;
}

pub fn main() !void {}
