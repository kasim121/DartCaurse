/*
==========================================================
HOW TO RUN
  swift async_await.swift
==========================================================
WHAT IS ASYNC AWAIT
Swift does not use Dart Future.
async function can wait with await.
The app can keep going while we wait.
==========================================================
*/

func sendOtp() async -> String {
    try? await Task.sleep(nanoseconds: 300_000_000)
    return "OTP sent"
}

func main() async {
    print("1) Login tapped")
    print("2) UI still free")
    print(await sendOtp())
}

await main()
