//! By convention, root.zig is the root source file when making a package.
const std = @import("std");
const Io = std.Io;
pub const string_case = @import("library.zig");

pub const toUpper = string_case.toUpper;
pub const toLower = string_case.toLower;
pub const toSentence = string_case.toSentence;

test "root re-export smoke: toUpper" {
    const allocator = std.testing.allocator;
    const value = try toUpper(allocator, "hello");
    defer allocator.free(value);

    try std.testing.expectEqualStrings("HELLO", value);
}

test "root re-export smoke: toLower" {
    const allocator = std.testing.allocator;
    const value = try toLower(allocator, "HELLO");
    defer allocator.free(value);

    try std.testing.expectEqualStrings("hello", value);
}

test "root re-export smoke: toSentence" {
    const allocator = std.testing.allocator;
    const value = try toSentence(allocator, "99hELLO");
    defer allocator.free(value);

    try std.testing.expectEqualStrings("99Hello", value);
}
