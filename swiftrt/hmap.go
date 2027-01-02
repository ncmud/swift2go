package swiftrt

import (
	"maps"
	"slices"
)

// HMap is a Swift `Dictionary` whose key type cannot be a Go map key (a set, an array, or a struct
// holding one). Entries are keyed by the canonical rendering HSet uses, so keys that Swift's
// Hashable equality calls equal, such as two sets with the same members, share one entry.
type HMap[K, V any] struct{ M map[string]HEntry[K, V] }

// HEntry is one HMap entry: the key as first stored, and its value.
type HEntry[K, V any] struct {
	Key   K
	Value V
}

// HMapOf is a dictionary literal: keys[i] maps to values[i].
func HMapOf[K, V any](keys []K, values []V) HMap[K, V] {
	d := HMap[K, V]{M: map[string]HEntry[K, V]{}}
	for i, k := range keys {
		d.M[hkey(k)] = HEntry[K, V]{Copy(k), values[i]}
	}
	return d
}

// HMapGet is `dict[key]`.
func HMapGet[K, V any](d HMap[K, V], k K) *V {
	e, ok := d.M[hkey(k)]
	if !ok {
		return nil
	}
	return &e.Value
}

// HMapSubscriptDefault is `dict[key, default: d]` as an rvalue.
func HMapSubscriptDefault[K, V any](d HMap[K, V], k K, def V) V {
	if e, ok := d.M[hkey(k)]; ok {
		return e.Value
	}
	return def
}

// HMapSet is `dict[key] = value`; nil removes the entry. A replaced entry keeps its original key,
// as Swift's does.
func HMapSet[K, V any](d *HMap[K, V], k K, v *V) {
	hk := hkey(k)
	if v == nil {
		delete(d.M, hk)
		return
	}
	if d.M == nil {
		d.M = map[string]HEntry[K, V]{}
	}
	if old, ok := d.M[hk]; ok {
		k = old.Key
	} else {
		k = Copy(k)
	}
	d.M[hk] = HEntry[K, V]{k, *v}
}

// HMapUpdateValueForKey is `updateValue(_:forKey:)`.
func HMapUpdateValueForKey[K, V any](d *HMap[K, V], v V, k K) *V {
	old := HMapGet(*d, k)
	HMapSet(d, k, &v)
	return old
}

// HMapRemoveValueForKey is `removeValue(forKey:)`.
func HMapRemoveValueForKey[K, V any](d *HMap[K, V], k K) *V {
	old := HMapGet(*d, k)
	delete(d.M, hkey(k))
	return old
}

// HMapRemoveAll is `removeAll()`.
func HMapRemoveAll[K, V any](d *HMap[K, V]) { d.M = nil }

// HMapRemoveAllKeepingCapacity is `Dictionary.removeAll(keepingCapacity:)`. The capacity hint has no
// effect, and the entries are dropped rather than cleared in place so copies keep theirs.
func HMapRemoveAllKeepingCapacity[K, V any](d *HMap[K, V], _ bool) { d.M = nil }

// HMapCount is `count`.
func HMapCount[K, V any](d HMap[K, V]) int { return len(d.M) }

// HMapIsEmpty is `isEmpty`.
func HMapIsEmpty[K, V any](d HMap[K, V]) bool { return len(d.M) == 0 }

// HMapKeys is `keys`.
func HMapKeys[K, V any](d HMap[K, V]) []K {
	out := make([]K, 0, len(d.M))
	for _, e := range HMapElements(d) {
		out = append(out, e.F0)
	}
	return out
}

// HMapValues is `values`.
func HMapValues[K, V any](d HMap[K, V]) []V {
	out := make([]V, 0, len(d.M))
	for _, e := range HMapElements(d) {
		out = append(out, e.F1)
	}
	return out
}

// HMapElements lists the key/value pairs in a deterministic order (Swift's order is unspecified).
func HMapElements[K, V any](d HMap[K, V]) []struct {
	F0 K
	F1 V
} {
	hks := slices.Sorted(maps.Keys(d.M))
	out := make([]struct {
		F0 K
		F1 V
	}, len(hks))
	for i, hk := range hks {
		out[i].F0, out[i].F1 = d.M[hk].Key, d.M[hk].Value
	}
	return out
}

// Elements lists the key/value pairs, for iteration.
func (d HMap[K, V]) Elements() []struct {
	F0 K
	F1 V
} {
	return HMapElements(d)
}

// HMapInit is `Dictionary()`: an empty dictionary.
func HMapInit[K, V any]() HMap[K, V] { return HMap[K, V]{} }

// HMapInitGroupingBy is `Dictionary(grouping:by:)` for a key type that can't be a Go map key.
func HMapInitGroupingBy[K, V any](xs []V, f func(V) K) HMap[K, []V] {
	d := HMap[K, []V]{M: map[string]HEntry[K, []V]{}}
	for _, x := range xs {
		k := f(x)
		hk := hkey(k)
		e, ok := d.M[hk]
		if !ok {
			e.Key = Copy(k)
		}
		e.Value = append(e.Value, x)
		d.M[hk] = e
	}
	return d
}

// HMapSortedBy is `Dictionary.sorted(by:)`.
func HMapSortedBy[K, V any](d HMap[K, V], less func(struct {
	F0 K
	F1 V
}, struct {
	F0 K
	F1 V
}) bool) []struct {
	F0 K
	F1 V
} {
	return SliceSortedBy(HMapElements(d), less)
}

// HMapMap is `Dictionary.map`: f is applied to each key/value pair.
func HMapMap[K, V, U any](d HMap[K, V], f func(struct {
	F0 K
	F1 V
}) U) []U {
	return SliceMap(HMapElements(d), f)
}

// HMapInitUniqueKeysWithValues is `Dictionary(uniqueKeysWithValues:)` for a key type that can't be a Go
// map key. A repeated key traps, as in Swift.
func HMapInitUniqueKeysWithValues[K, V any](pairs []struct {
	F0 K
	F1 V
}) HMap[K, V] {
	d := HMap[K, V]{M: map[string]HEntry[K, V]{}}
	for _, p := range pairs {
		hk := hkey(p.F0)
		if _, dup := d.M[hk]; dup {
			Trap("Dictionary literal contains duplicate keys")
		}
		d.M[hk] = HEntry[K, V]{Copy(p.F0), p.F1}
	}
	return d
}

// HMapMapValues is `dict.mapValues(f)`: the same keys with transformed values.
func HMapMapValues[K, V, U any](d HMap[K, V], f func(V) U) HMap[K, U] {
	out := HMap[K, U]{M: make(map[string]HEntry[K, U], len(d.M))}
	for hk, e := range d.M {
		out.M[hk] = HEntry[K, U]{e.Key, f(e.Value)}
	}
	return out
}
