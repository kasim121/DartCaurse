/*
==========================================================
HOW TO RUN
  swift 01_async_await.swift
==========================================================
async function can wait with await.
==========================================================
*/

func sendOtp() async -> String {
    try? await Task.sleep(nanoseconds: 200_000_000)
    return "OTP sent"
}

func main() async {
    print("login tapped")
    print(await sendOtp())
}

await main()
