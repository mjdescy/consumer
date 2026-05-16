const std = @import("std");

/// Returns an uppercase copy of `input` using ASCII rules.
/// Caller owns the returned slice.
pub fn toUpper(allocator: std.mem.Allocator, input: []const u8) ![]u8 {
    const output = try allocator.alloc(u8, input.len);
    for (input, 0..) |char, index| {
        output[index] = std.ascii.toUpper(char);
    }
    return output;
}

/// Returns a lowercase copy of `input` using ASCII rules.
/// Caller owns the returned slice.
pub fn toLower(allocator: std.mem.Allocator, input: []const u8) ![]u8 {
    const output = try allocator.alloc(u8, input.len);
    for (input, 0..) |char, index| {
        output[index] = std.ascii.toLower(char);
    }
    return output;
}

/// Returns sentence-cased text by lowercasing everything and
/// capitalizing the first alphabetic character.
/// Caller owns the returned slice.
pub fn toSentence(allocator: std.mem.Allocator, input: []const u8) ![]u8 {
    const output = try allocator.alloc(u8, input.len);

    var first_alpha_done = false;
    for (input, 0..) |char, index| {
        const lower = std.ascii.toLower(char);
        if (!first_alpha_done and std.ascii.isAlphabetic(lower)) {
            output[index] = std.ascii.toUpper(lower);
            first_alpha_done = true;
        } else {
            output[index] = lower;
        }
    }

    return output;
}

test "toUpper converts ASCII characters" {
    const allocator = std.testing.allocator;
    const value = try toUpper(allocator, "Hello, zig!");
    defer allocator.free(value);

    try std.testing.expectEqualStrings("HELLO, ZIG!", value);
}

test "toLower converts ASCII characters" {
    const allocator = std.testing.allocator;
    const value = try toLower(allocator, "Hello, ZIG!");
    defer allocator.free(value);

    try std.testing.expectEqualStrings("hello, zig!", value);
}

test "toSentence lowercases and capitalizes first alphabetic character" {
    const allocator = std.testing.allocator;
    const value = try toSentence(allocator, "123hELLO, ZIG!");
    defer allocator.free(value);

    try std.testing.expectEqualStrings("123Hello, zig!", value);
}
