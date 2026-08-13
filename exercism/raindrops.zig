const std = @import("std");
pub fn convert(buffer: []u8, n: u32) []const u8 {
    var start: usize = 0;
    if (n % 3 == 0) {
        @memcpy(buffer[start .. start + 5], "Pling");
        start += 5;
    }
    if (n % 5 == 0) {
        @memcpy(buffer[start .. start + 5], "Plang");
        start += 5;
    }
    if (n % 7 == 0) {
        @memcpy(buffer[start .. start + 5], "Plong");
        start += 5;
    }

    if (n % 3 != 0 and n % 5 != 0 and n % 7 != 0) {
        return std.fmt.bufPrint(buffer, "{d}", .{n}) catch {
            return buffer;
        };
    }

    return buffer[0..start];
}

pub fn main() void {
    var buffer: [15]u8 = undefined;
    const result = convert(&buffer, 28);
    _ = result;
    const result_2 = convert(&buffer, 13);
    _ = result_2;
    // std.debug.print("Result: {}\n", .{result});
}
