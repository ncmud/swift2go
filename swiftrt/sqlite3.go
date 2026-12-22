package swiftrt

import "unsafe"

// The SQLite C module's names that transpiled code calls on a connection handle a Go package hands out,
// such as a GRDB stand-in's `Database.sqliteConnection`. The handle implements the call.

// CMacroSQLITE_LIMIT_VARIABLE_NUMBER is the sqlite3_limit category of the most parameters a statement takes.
const CMacroSQLITE_LIMIT_VARIABLE_NUMBER int32 = 9 //nolint:revive // C name

// SQLiteLimiter is a SQLite connection handle that serves sqlite3_limit.
type SQLiteLimiter interface {
	Sqlite3Limit(id, value int32) int32
}

// CFSqlite3_limit is C `sqlite3_limit(_:_:_:)`: it sets the connection's run-time limit id to value, or
// leaves it for a negative value, and returns the limit before the call.
func CFSqlite3_limit(conn any, id, value int32) int32 { //nolint:revive // C name
	l, ok := conn.(SQLiteLimiter)
	if !ok {
		panic("swiftrt: sqlite3_limit on a connection handle that does not serve it")
	}
	return l.Sqlite3Limit(id, value)
}

// CMacroSQLITE_OK is the SQLite result code of success.
const CMacroSQLITE_OK int32 = 0 //nolint:revive // C name

// The flags of sqlite3_deserialize.
const (
	CMacroSQLITE_DESERIALIZE_FREEONCLOSE int32 = 1 //nolint:revive // C name
	CMacroSQLITE_DESERIALIZE_RESIZEABLE  int32 = 2 //nolint:revive // C name
	CMacroSQLITE_DESERIALIZE_READONLY    int32 = 4 //nolint:revive // C name
)

// SQLiteImager is a SQLite connection handle that serves sqlite3_serialize and sqlite3_deserialize.
// Go owns the bytes on both sides: serialize hands back a copy of the database, nil when it fails,
// and deserialize copies data into memory SQLite owns.
type SQLiteImager interface {
	Sqlite3Serialize(schema string, flags uint32) []byte
	Sqlite3Deserialize(schema string, data []byte, maxSize int64, flags uint32) int32
}

func sqliteImager(conn any, fn string) SQLiteImager {
	l, ok := conn.(SQLiteImager)
	if !ok {
		panic("swiftrt: " + fn + " on a connection handle that does not serve it")
	}
	return l
}

// CFSqlite3_serialize is C `sqlite3_serialize(_:_:_:_:)`: a pointer to the bytes of the schema's
// database, nil when it cannot be serialized, with their count stored in size.
func CFSqlite3_serialize(conn any, schema *any, size *int64, flags uint32) *any { //nolint:revive // C name
	b := sqliteImager(conn, "sqlite3_serialize").Sqlite3Serialize(cStringArg(schema), flags)
	if b == nil {
		return nil
	}
	if size != nil {
		*size = int64(len(b))
	}
	var held any = b
	return &held
}

// CFSqlite3_malloc64 is C `sqlite3_malloc64(_:)`: n zeroed bytes, nil for a size Go cannot allocate.
func CFSqlite3_malloc64(n uint64) *any { //nolint:revive // C name
	if n > 1<<40 {
		return nil
	}
	var held any = make([]byte, n)
	return &held
}

// CFSqlite3_deserialize is C `sqlite3_deserialize(_:_:_:_:_:_:)`. SQLite takes its own copy of the
// first size bytes at data.
func CFSqlite3_deserialize(conn any, schema *any, data *uint8, size, maxSize int64, flags uint32) int32 { //nolint:revive // C name
	var b []byte
	if data != nil && size > 0 {
		b = unsafe.Slice(data, size) //nolint:gosec // the caller vouches for size bytes at data, as in C
	}
	return sqliteImager(conn, "sqlite3_deserialize").Sqlite3Deserialize(cStringArg(schema), b, maxSize, flags)
}
