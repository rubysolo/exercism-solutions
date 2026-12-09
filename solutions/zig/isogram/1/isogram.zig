const std = @import("std");

pub fn isIsogram(str: []const u8) !bool {
    var gpa: std.heap.DebugAllocator(.{}) = .init;
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var counts = std.AutoHashMap(u8, u32).init(allocator);
    defer counts.deinit();

    for (str) |byte| {
        const lower = std.ascii.toLower(byte);
        switch (lower) {
            'a'...'z' => {
                const result = try counts.getOrPut(lower);
                if (result.found_existing) {
                    return false;
                }
                result.value_ptr.* = 1;
            },
            else => {},
        }
    }

    return true;
}
