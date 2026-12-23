package swiftrt

import (
	"slices"
	"testing"
)

type column struct {
	F0 string
	F1 int
}

type columnRow []column

func (r *columnRow) Elements() []column { return *r }

func TestRowFilterKeepsColumnOrder(t *testing.T) {
	row := &columnRow{column{"id", 1}, column{"name", 2}, column{"score", 3}}
	got := RowFilter(row, func(c column) bool { return c.F0 != "id" })
	if want := []column{{"name", 2}, {"score", 3}}; !slices.Equal(got, want) {
		t.Fatalf("got %v, want %v", got, want)
	}
}
