const assert = @import("std").debug.assert;
// Manage a game player's High Score list.

// Your task is to build a high-score component of the classic Frogger game,
// one of the highest selling and most addictive games of all time,
// and a classic of the arcade era.
// Your task is to write methods that return
// - the highest score from the list,
// - the last added score
// - and the three highest scores.
pub const HighScores = struct {
    // This struct, as well as its fields and methods, needs to be implemented.

    last: ?i32,
    topThree: [3]i32,
    len: usize,

    pub fn init(scores: []const i32) HighScores {
        const len = @min(scores.len, 3);
        var topThree: [3]i32 = @splat(0);

        for (scores) |score| {
            inline for (0..topThree.len) |i| {
                if (score > topThree[i]) {
                    sort(&topThree, score, i);
                    break;
                }
            }
        }

        const result = HighScores{
            .last = scores[scores.len - 1],
            .topThree = topThree,
            .len = len,
        };
        return result;
    }

    fn sort(topThree: *[3]i32, score: i32, comptime start: usize) void {
        inline for ((start + 1)..3) |i| {
            topThree[3 - i] = topThree[3 - i - 1];
        }
        topThree[start] = score;
    }

    pub fn latest(self: *const HighScores) ?i32 {
        return self.last;
    }

    pub fn personalBest(self: *const HighScores) ?i32 {
        return self.topThree[0];
    }

    pub fn personalTopThree(self: *const HighScores) []const i32 {
        return self.topThree[0..@min(self.len, 3)];
    }
};

pub fn main() void {
    assert(HighScores.init(&[_]i32{ 30, 50, 20, 70 }).latest() == 70);
}
