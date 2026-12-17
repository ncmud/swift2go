//go:build !darwin

package swiftrt

// CFPthread_self is `pthread_self()`, a `pthread_t` that is a `UInt` here. A thread is a goroutine.
func CFPthread_self() uint { return uint(goroutineID()) } //nolint:revive // C name

// CFPthread_equal is `pthread_equal(_:_:)`.
func CFPthread_equal(a, b uint) int32 { //nolint:revive // C name
	if a == b {
		return 1
	}
	return 0
}
