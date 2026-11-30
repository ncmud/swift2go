package swiftrt

import (
	"slices"
	"testing"
)

func TestSliceInsertContentsOfAt(t *testing.T) {
	xs := []string{"a", "b", "c"}
	SliceInsertContentsOfAt(&xs, []string{"y", "z", ""}, 1)
	if want := []string{"a", "y", "z", "", "b", "c"}; !slices.Equal(xs, want) {
		t.Errorf("got %q, want %q", xs, want)
	}
	SliceInsertContentsOfAt(&xs, []string{"end"}, len(xs))
	if xs[len(xs)-1] != "end" {
		t.Errorf("append at count: %q", xs)
	}
}

func TestStringAppending(t *testing.T) {
	if got := StringAppending("abc", "def"); got != "abcdef" {
		t.Errorf("got %q", got)
	}
}

func TestNSRegularExpressionInitPatternOptions(t *testing.T) {
	count := func(re *Regex, s string) int { return len(re.findAll(s)) }
	if n := count(NSRegularExpressionInitPatternOptions(`a(.*)b`, NSRegularExpressionOptionsDotMatchesLineSeparators), "a1\n2b"); n != 1 {
		t.Errorf("dotMatchesLineSeparators: %d matches, want 1", n)
	}
	if n := count(NSRegularExpressionInitPatternOptions(`a(.*)b`, 0), "a1\n2b"); n != 0 {
		t.Errorf("no options: %d matches, want 0", n)
	}
	re := NSRegularExpressionInitPatternOptions("^abc$", NSRegularExpressionOptionsCaseInsensitive|NSRegularExpressionOptionsAnchorsMatchLines)
	if n := count(re, "x\nABC\ny"); n != 1 {
		t.Errorf("caseInsensitive|anchorsMatchLines: %d matches, want 1", n)
	}
	if re.Pattern != "^abc$" {
		t.Errorf("Pattern = %q", re.Pattern)
	}
}
