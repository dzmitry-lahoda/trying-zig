const std = @import("std");
pub fn convert(buffer: []u8, n: u32) []const u8 {
    var writer: std.Io.Writer = .fixed(buffer);

    if (n % 3 == 0) {
        writer.writeAll("Pling") catch unreachable;
    }
    if (n % 5 == 0) {
        writer.writeAll("Plang") catch unreachable;
    }
    if (n % 7 == 0) {
        writer.writeAll("Plong") catch unreachable;
    }

    if (n % 3 != 0 and n % 5 != 0 and n % 7 != 0) {
        writer.print("{d}", .{n}) catch unreachable;
    }

    return buffer[0..writer.end];
}

pub fn main() void {
    var buffer: [15]u8 = undefined;
    const result = convert(&buffer, 28);
    _ = result;
    const result_2 = convert(&buffer, 13);
    _ = result_2;
    // std.debug.print("Result: {}\n", .{result});
}
