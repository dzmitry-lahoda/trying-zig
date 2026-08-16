pub fn isLeapYear(year: u32) bool {
    return year % 4 == 0 and (year % 100 != 0 or year % 400 == 0);
}

const std = @import("std");
pub fn main() void {
    const year: u32 = 2020;
    const leap = isLeapYear(year);
    std.debug.print("{d} is a leap year: {}\n", .{ year, leap });
}
