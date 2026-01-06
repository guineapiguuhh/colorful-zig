const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});

    const mod = b.addModule("colorful", .{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
    });

    const test_step = b.step("test", "Run tests");
    {
        const mod_tests = b.addTest(.{
            .root_module = mod,
        });
        const run_mod_tests = b.addRunArtifact(mod_tests);
        test_step.dependOn(&run_mod_tests.step);
    }

    const exe_check = b.addExecutable(.{
        .name = "colorful",
        .root_module = mod,
    });

    const check_step = b.step("check", "check if compiles");
    check_step.dependOn(&exe_check.step);
}
