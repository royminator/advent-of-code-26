package lib

import "core:fmt"
import "core:mem"

with_tracking_allocator :: proc(f: proc()) {
    track: mem.Tracking_Allocator
    mem.tracking_allocator_init(&track, context.allocator)
    context.allocator = mem.tracking_allocator(&track)
    f()
    defer track_mem(&track)
}

track_mem :: proc(track: ^mem.Tracking_Allocator) {
    if len(track.allocation_map) > 0 {
        fmt.println("=== non freed memory detected ===")
        for _, alloc in track.allocation_map {
            fmt.printfln("%v bytes @ %v", alloc.size, alloc.location)
        }
    }
    mem.tracking_allocator_destroy(track)
}
