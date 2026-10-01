/*
==========================================================
HOW TO RUN
  swift 05_jit_vs_aot.swift
==========================================================
WHAT IS JIT
JIT means Just In Time. iPhone apps do not use JIT
like Flutter debug. Do not say Swift uses JIT on device.

WHAT IS AOT
AOT means Ahead Of Time.
Swift is compiled to native machine code before the app runs.

HOW AOT IS CALLED
I do not call AOT() in Swift.
Xcode calls it on build / archive:
  Product > Archive
  xcodebuild
Debug run is compiled but not fully optimized.
Release Archive is production AOT.
==========================================================
*/

func main() {
    print("Swift iOS = AOT. Debug = unoptimized compile.")
    print("Release / Archive = optimized AOT for the user.")
}

main()
