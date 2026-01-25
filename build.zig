const std = @import("std");

pub fn build(
    b: *std.Build,
) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const root_module = b.addModule("colorful", .{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize,
    });

    const test_step = b.step("test", "Run tests");
    {
        const mod_tests = b.addTest(.{
            .root_module = b.addModule("test", .{
                .root_source_file = b.path("src/test.zig"),
                .target = target,
                .optimize = optimize,
            }),
        });
        const run_mod_tests = b.addRunArtifact(mod_tests);
        test_step.dependOn(&run_mod_tests.step);
    }

    const check_step = b.step("check", "check if compiles");
    {
        const exe_check = b.addExecutable(.{
            .name = "colorful",
            .root_module = root_module,
        });
        check_step.dependOn(&exe_check.step);
    }

    const docs_step = b.step("docs", "generate docs");
    {
        const docs_obj = b.addObject(.{
            .name = "colorful",
            .root_module = root_module,
        });
        const install_docs = b.addInstallDirectory(.{
            .source_dir = docs_obj.getEmittedDocs(),
            .install_dir = .prefix,
            .install_subdir = "docs",
        });
        docs_step.dependOn(&install_docs.step);
    }
}
