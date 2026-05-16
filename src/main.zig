const std = @import("std");
const Io = std.Io;

const consumer = @import("consumer");
const library = @import("library");

pub fn main(init: std.process.Init) !void {
    const arena: std.mem.Allocator = init.arena.allocator();
    const str = "this is a lowercase string.";
    const upper = try library.toUpper(arena, str);

    std.debug.print("{s}\n", .{upper});

    // In order to do I/O operations need an `Io` instance.
    const io = init.io;

    // Stdout is for the actual output of your application, for example if you
    // are implementing gzip, then only the compressed bytes should be sent to
    // stdout, not any debugging messages.
    var stdout_buffer: [1024]u8 = undefined;
    var stdout_file_writer: Io.File.Writer = .init(.stdout(), io, &stdout_buffer);
    const stdout_writer = &stdout_file_writer.interface;

    _ = try stdout_writer.write(upper);

    try stdout_writer.flush(); // Don't forget to flush!
}
