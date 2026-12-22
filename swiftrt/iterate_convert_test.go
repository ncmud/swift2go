package swiftrt

import "testing"

func TestIterateConvertsLiteralTuplesToParameterTypes(t *testing.T) {
	type pair = struct {
		F0 int64
		F1 int64
	}
	got := Iterate[pair]([]struct {
		F0 int
		F1 int
	}{{10, 16}, {18, 19}})
	if len(got) != 2 || got[0] != (pair{10, 16}) || got[1] != (pair{18, 19}) {
		t.Fatalf("got %v", got)
	}
	nested := Iterate[[]int64]([][]int{{1, 2}})
	if len(nested) != 1 || nested[0][1] != 2 {
		t.Fatalf("got %v", nested)
	}
}
