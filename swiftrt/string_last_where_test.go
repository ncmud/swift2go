package swiftrt

import "testing"

func TestStringLastWhere(t *testing.T) {
	ws := func(c Character) bool { return c == " " }
	if p := StringLastWhere("ab. ", func(c Character) bool { return !ws(c) }); p == nil || *p != "." {
		t.Fatalf("got %v", p)
	}
	if p := StringLastWhere("   ", func(c Character) bool { return !ws(c) }); p != nil {
		t.Fatalf("got %v", *p)
	}
}
