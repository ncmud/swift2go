package swiftrt

import (
	"fmt"
	"reflect"
	"strings"
)

// Iterate turns any Swift sequence the emitter has no direct loop for into a slice of its elements.
func Iterate[T any](seq any) []T {
	switch s := seq.(type) {
	case []T:
		return s
	case Range[int]:
		return any(rangeInts(s.Lo, s.Hi)).([]T)
	case ClosedRange[int]:
		return any(rangeInts(s.Lo, s.Hi+1)).([]T)
	case interface{ Elements() []T }:
		return s.Elements()
	case string:
		return any(StringChars(s)).([]T)
	case Substring:
		return any(StringChars(s.String())).([]T)
	}
	rv := reflect.ValueOf(seq)
	switch rv.Kind() {
	case reflect.Slice, reflect.Array:
		out := make([]T, rv.Len())
		for i := range out {
			out[i] = iterateElement[T](rv.Index(i))
		}
		return out
	case reflect.Map:
		// A Set, in the order SetElements gives its elements.
		out := make([]T, 0, rv.Len())
		for it := rv.MapRange(); it.Next(); {
			if v, ok := it.Key().Interface().(T); ok {
				out = append(out, v)
			}
		}
		sortDeterministic(out)
		return out
	case reflect.Struct:
		if out, ok := iterateIntegerRange[T](rv); ok {
			return out
		}
		if f := rv.FieldByName("Items"); f.IsValid() {
			return Iterate[T](f.Interface())
		}
	}
	panic(fmt.Sprintf("swiftrt.Iterate: cannot iterate %T", seq))
}

// RowFilter is `row.filter(_:)` for GRDB's Row, a collection of its (column name, value) pairs. `filter` is the
// standard library's, so the emitter looks for it here and not in the package that stands in for GRDB.
func RowFilter[E any](row interface{ Elements() []E }, isIncluded func(E) bool) []E {
	return SliceFilter(row.Elements(), isIncluded)
}

// iterateElement is v as a T. A literal whose element type Swift inferred from context, such as the tuples of
// `@Test(arguments: [(10, 16)])` for Int64 parameters, reaches here with its default types (int) and is converted
// field by field.
func iterateElement[T any](v reflect.Value) T {
	if t, ok := v.Interface().(T); ok {
		return t
	}
	var out T
	convertInto(reflect.ValueOf(&out).Elem(), v)
	return out
}

func convertInto(dst, src reflect.Value) {
	for src.Kind() == reflect.Interface && !src.IsNil() {
		src = src.Elem()
	}
	switch {
	case src.Type().AssignableTo(dst.Type()):
		dst.Set(src)
	case dst.Kind() == reflect.Struct && src.Kind() == reflect.Struct && dst.NumField() == src.NumField():
		for i := 0; i < dst.NumField(); i++ {
			convertInto(dst.Field(i), src.Field(i))
		}
	case dst.Kind() == reflect.Slice && src.Kind() == reflect.Slice:
		if src.IsNil() {
			return
		}
		dst.Set(reflect.MakeSlice(dst.Type(), src.Len(), src.Len()))
		for i := 0; i < src.Len(); i++ {
			convertInto(dst.Index(i), src.Index(i))
		}
	case isNumericKind(src.Kind()) && isNumericKind(dst.Kind()):
		dst.Set(src.Convert(dst.Type()))
	default:
		panic(fmt.Sprintf("swiftrt.Iterate: cannot convert %s to %s", src.Type(), dst.Type()))
	}
}

// isNumericKind is whether k is a signed or unsigned integer or a float: the kinds a literal's default type and its
// contextual type are drawn from.
func isNumericKind(k reflect.Kind) bool {
	return k >= reflect.Int && k <= reflect.Uint64 || k == reflect.Float32 || k == reflect.Float64
}

// rangeValues is lo..<hi as a slice.
func rangeValues[T Integer](lo, hi T) []T {
	out := []T{}
	for i := lo; i < hi; i++ {
		out = append(out, i)
	}
	return out
}

func rangeInts(lo, hi int) []int {
	out := make([]int, 0, max(0, hi-lo))
	for i := lo; i < hi; i++ {
		out = append(out, i)
	}
	return out
}

// iterateIntegerRange lists a Range or ClosedRange of any integer type, such as `0..<n` of UInt64.
func iterateIntegerRange[T any](rv reflect.Value) ([]T, bool) {
	name := rv.Type().Name()
	closed := strings.HasPrefix(name, "ClosedRange[")
	if !closed && !strings.HasPrefix(name, "Range[") || rv.Type().PkgPath() != reflect.TypeFor[Range[int]]().PkgPath() {
		return nil, false
	}
	lo, hi := rv.FieldByName("Lo"), rv.FieldByName("Hi")
	et := reflect.TypeFor[T]()
	var out []T
	switch {
	case lo.CanInt():
		end := hi.Int()
		for i := lo.Int(); i < end || closed && i == end; i++ {
			out = append(out, reflect.ValueOf(i).Convert(et).Interface().(T)) //nolint:forcetypeassert // converted to T
			if closed && i == end {
				break
			}
		}
	case lo.CanUint():
		end := hi.Uint()
		for i := lo.Uint(); i < end || closed && i == end; i++ {
			out = append(out, reflect.ValueOf(i).Convert(et).Interface().(T)) //nolint:forcetypeassert // converted to T
			if closed && i == end {
				break
			}
		}
	default:
		return nil, false
	}
	return out, true
}
