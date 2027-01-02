package swiftrt

import "testing"

func TestHeapOf(t *testing.T) {
	h := HeapOf[int](nil, 3, 1, 2)
	for _, want := range []int{1, 2, 3} {
		if v := HeapPopMin(&h); v == nil || *v != want {
			t.Fatalf("want %d, got %v", want, v)
		}
	}
	if HeapPopMin(&h) != nil {
		t.Fatal("heap should be empty")
	}
	e := HeapOf[int](nil)
	if !HeapIsEmpty(e) {
		t.Fatal("empty literal")
	}
}
