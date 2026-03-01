import Testing
import unistd
@testable import GoodTimes

@Test func example() async throws {
    let timer = GoodTimer().start()
    sleep(10)
    timer.pause()
    #expect(timer.currentTime.rounded() == 10)
    sleep(10)
    #expect(timer.currentTime.rounded() == 10)
    timer.start()
    sleep(10)
    #expect(timer.currentTime.rounded() == 20)
    timer.stop()
    #expect(timer.currentTime.rounded() == 0)
}
