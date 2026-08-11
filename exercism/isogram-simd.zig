pub fn isIsogram(str: []const u8) bool {
    // SIMD feels bad here
    // need somehow shift all number in vecotor to index
    // but require too many ops and copies per alphabed ranges
    // so not sure it worth..
    // lazy to ingcarnate this
}

pub fn main() void {}
