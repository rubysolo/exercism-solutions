const std = @import("std");

pub fn isIsogram(str: []const u8) bool {
    var flags: std.bit_set.StaticBitSet(26) = .empty;
    
    for (str) |byte| {
        const lower = std.ascii.toLower(byte);
        
        switch (lower) {
            'a'...'z' => {
                const index = lower - 'a';
                
                if (flags.isSet(index)) {
                    return false;
                }
    
                flags.set(index);
            },
            else => {},
        }
    }

    return true;
}
