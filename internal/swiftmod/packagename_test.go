package swiftmod

import "testing"

func TestPackageName(t *testing.T) {
	for dir, want := range map[string]string{
		"/x/ncmud":     "ncmud",
		"/x/ncmud-gen": "ncmud_gen",
		"/x/Ncmud.Gen": "ncmud_gen",
		"/x/2fast":     "_fast",
	} {
		if got := PackageName(dir); got != want {
			t.Errorf("PackageName(%q) = %q, want %q", dir, got, want)
		}
	}
}
