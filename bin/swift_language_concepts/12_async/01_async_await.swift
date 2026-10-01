/*
==========================================================
HOW TO RUN
  swift 01_async_await.swift
==========================================================
SPEAKING ANSWER

WHAT IS ASYNC AWAIT
async means a function can wait without blocking.
await pauses until that async work finishes,
then we get the result.

Interview:
"I mark the function async, wait with await,
and use it for network or delay work like sendOtp."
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
