package swiftrt

import "testing"

type fakeImager struct{ db []byte }

func (f *fakeImager) Sqlite3Serialize(_ string, _ uint32) []byte { return append([]byte(nil), f.db...) }
func (f *fakeImager) Sqlite3Deserialize(_ string, data []byte, _ int64, _ uint32) int32 {
	f.db = append([]byte(nil), data...)
	return CMacroSQLITE_OK
}

func TestSqliteImageRoundTrip(t *testing.T) {
	src := &fakeImager{db: []byte("hello image")}
	var size int64
	start := CFSqlite3_serialize(src, CStringOf("main"), &size, 0)
	if start == nil || size != 11 {
		t.Fatalf("serialize: %v %d", start, size)
	}
	buf := UnsafeRawBufferPointerInitStartCount(Some[any](*start), int(size))
	base := UnsafeRawBufferPointerBaseAddress(buf)
	cp := CFSqlite3_malloc64(uint64(UnsafeRawBufferPointerCount(buf)))
	UnsafeMutableRawPointerCopyMemoryFromByteCount(*cp, *base, UnsafeRawBufferPointerCount(buf))
	dst := &fakeImager{}
	code := CFSqlite3_deserialize(dst, CStringOf("main"), UnsafeMutableRawPointerAssumingMemoryBoundTo(*cp, TypeOf[uint8]()), size, size, uint32(CMacroSQLITE_DESERIALIZE_FREEONCLOSE|CMacroSQLITE_DESERIALIZE_RESIZEABLE))
	if code != CMacroSQLITE_OK || string(dst.db) != "hello image" {
		t.Fatalf("deserialize: %d %q", code, dst.db)
	}
	if UnsafeRawBufferPointerBaseAddress([]byte{}) != nil {
		t.Fatal("an empty buffer has no base address")
	}
}

func TestAnyComponentsSeparatedBy(t *testing.T) {
	got := AnyComponentsSeparatedBy("a\n\nb\n\nc", "\n\n")
	if len(got) != 3 || got[1] != "b" {
		t.Fatalf("got %q", got)
	}
}
