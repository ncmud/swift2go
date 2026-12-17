package swiftrt

import (
	"testing"
	"time"
)

func TestCalendarTimeOfDayHelpers(t *testing.T) {
	for _, zone := range []string{"UTC", "America/New_York", "Asia/Kolkata"} {
		loc, err := time.LoadLocation(zone)
		if err != nil {
			t.Skip(err)
		}
		c := Calendar{TimeZone{loc}}
		when := Date(1_700_000_000)
		zero := 0
		mid := CalendarNextDateAfterMatchingMatchingPolicy(c, when-1, DateComponentsInitHourMinuteSecond(&zero, &zero, &zero), CalendarMatchingPolicyNextTime)
		if mid == nil || *mid < when || *mid-when > 90000 || mid.Time().In(loc).Hour() != 0 {
			t.Errorf("%s: midnight %v", zone, mid)
		}
		if s := CalendarStartOfDayFor(c, when); s > when || when-s >= 90000 || s.Time().In(loc).Hour() != 0 {
			t.Errorf("%s: start of day %v", zone, s)
		}
		h := CalendarDateIntervalOfFor(c, CalendarComponentHour, when)
		if h == nil || h.Start > when || when >= h.End || DateIntervalDuration(*h) != 3600 || h.Start.Time().In(loc).Minute() != 0 {
			t.Errorf("%s: hour %v", zone, h)
		}
	}
}
