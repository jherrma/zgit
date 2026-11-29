const std = @import("std");

pub const Diagnostic = struct {
    buffer: [256]u8 = undefined,
    len: usize = 0,

    pub fn set(self: *Diagnostic, comptime fmt: []const u8, args: anytype) void {
        const message_error_too_long = "<error message too long>";
        // replaces the error with a place holder if the message is too long for the buffer
        const msg = std.mem.print(&self.buffer, fmt, args) catch {
            @memcpy(self.buffer[0..message_error_too_long.len], message_error_too_long);
            self.len = message_error_too_long.len;
            return;
        };
        self.len = msg.len;
    }

    pub fn message(self: *Diagnostic) []const u8 {
        return self.buffer[0..self.len];
    }
};
