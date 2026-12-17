package swiftrt

import "testing"

func TestSetByHMapAndPthreadHelpers(t *testing.T) {
	set := map[int]struct{}{5: {}, 3: {}, 9: {}}
	if p := SetMinBy(set, func(a, b int) bool { return a > b }); p == nil || *p != 9 {
		t.Errorf("SetMinBy = %v", p)
	}
	if p := SetMaxBy(set, func(a, b int) bool { return a > b }); p == nil || *p != 3 {
		t.Errorf("SetMaxBy = %v", p)
	}
	if SetMinBy(map[int]struct{}{}, func(a, b int) bool { return a < b }) != nil {
		t.Error("SetMinBy of an empty set")
	}
	d := HMapOf([]*int{nil, new(int)}, []int{1, 2})
	sorted := HMapSortedBy(d, func(a, b struct {
		F0 *int
		F1 int
	}) bool {
		return a.F1 > b.F1
	})
	if len(sorted) != 2 || sorted[0].F1 != 2 {
		t.Errorf("HMapSortedBy = %v", sorted)
	}
	if got := HMapMap(d, func(e struct {
		F0 *int
		F1 int
	}) int {
		return e.F1 * 10
	}); len(got) != 2 {
		t.Errorf("HMapMap = %v", got)
	}
	if AnyRangeOfOptions("Hello", "ll", NSStringCompareOptionsLiteral) == nil {
		t.Error("AnyRangeOfOptions")
	}
	if CFPthread_equal(CFPthread_self(), CFPthread_self()) == 0 {
		t.Error("pthread_equal of the same thread")
	}
	var s = "The Armoury"
	StringReplaceSubrangeWith(&s, NewClosedRange[int](0, 0), "t")
	StringReplaceSubrangeWith(&s, NewRange[int](1, 2), "H")
	if s != "tHe Armoury" {
		t.Errorf("StringReplaceSubrangeWith = %q", s)
	}
}
