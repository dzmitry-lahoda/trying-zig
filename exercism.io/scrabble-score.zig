pub fn score(s: []const u8) u32 {
    var total = 0;
    for (s) |c| {
        const letter = switch (c) {
            'A', 'E', 'I', 'O', 'U', 'L', 'N', 'R', 'S', 'T' => 1,
            'a', 'e', 'i', 'o', 'u', 'l', 'n', 'r', 's', 't' => 1,
            'D', 'G' => 2,
            'd', 'g' => 2,
            'B', 'C', 'M', 'P' => 3,
            'b', 'c', 'm', 'p' => 3,
            'F', 'H', 'V', 'W', 'Y' => 4,
            'f', 'h', 'v', 'w', 'y' => 4,
            'K' => 5,
            'k' => 5,
            'J', 'X' => 8,
            'j', 'x' => 8,
            'Q', 'Z' => 10,
            'q', 'z' => 10,
            else => 0,
        };
        total += letter;
    }
    return total;
}

pub fn main() void {}
