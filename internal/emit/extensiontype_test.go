package emit

import (
	"testing"

	"github.com/ncmud/swift2go/internal/types"
)

// A type a module declares in an extension of another module's type is that module's, not the extended
// type's module's, for a third module that depends on both.
func TestExtensionDeclaredTypeOwner(t *testing.T) {
	const name = "World.Throw.Outcome"
	world := &Module{Name: "World", Pkg: "world", typeKinds: map[string]string{"World.Throw": "enum_decl"}}
	magic := &Module{Name: "Magic", Pkg: "magic", typeKinds: map[string]string{name: "enum_decl"}}
	tests := &Module{Name: "Tests", Pkg: "tests", importPkgs: map[string]string{}, Deps: []*Module{world, magic}}
	got := tests.GoType(&types.Type{Kind: types.Named, Name: name}, nil)
	if got != "magic.ThrowOutcome" {
		t.Errorf("GoType(%s) = %s, want magic.ThrowOutcome", name, got)
	}
}
