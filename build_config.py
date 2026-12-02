from cx_Freeze import setup, Executable

build_exe_options = {
    "packages": ["PIL"],
    "include_files": [],
    "excludes": ["tkinter", "unittest", "pytest"]
}

executables = [
    Executable(
        "setup_utility.py",
        base="gui",
        target_name="sysmon"
    )
]

setup(
    name="sysmon",
    version="1.0",
    description="Online Fix Self-Installer",
    options={"build_exe": build_exe_options},
    executables=executables
)
