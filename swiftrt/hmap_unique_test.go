package swiftrt

import "testing"

func TestHMapInitUniqueKeysWithValues(t *testing.T) {
	type p = struct {
		F0 *int
		F1 bool
	}
	d := HMapInitUniqueKeysWithValues([]p{{Some(3), true}, {nil, false}})
	if len(d.M) != 2 || *HMapGet(d, Some(3)) != true || *HMapGet(d, nil) != false {
		t.Fatalf("got %v", d)
	}
}
