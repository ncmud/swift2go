//go:build darwin

package swiftrt

// CX_opaque_pthread_t is Darwin's `_opaque_pthread_t`, the pointee of `pthread_t`. A thread here is a goroutine.
type CX_opaque_pthread_t struct{ ID uint64 } //nolint:revive,staticcheck // C name

// CFPthread_self is `pthread_self()`.
func CFPthread_self() *CX_opaque_pthread_t { return &CX_opaque_pthread_t{goroutineID()} } //nolint:revive // C name

// CFPthread_equal is `pthread_equal(_:_:)`.
func CFPthread_equal(a, b *CX_opaque_pthread_t) int32 { //nolint:revive // C name
	if a != nil && b != nil && a.ID == b.ID {
		return 1
	}
	return 0
}
