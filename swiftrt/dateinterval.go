package swiftrt

import "time"

// DateInterval is Foundation `DateInterval`.
type DateInterval struct{ Start, End Date }

// DateIntervalInitStartEnd is `DateInterval(start:end:)`.
func DateIntervalInitStartEnd(start, end Date) DateInterval {
	if end < start {
		Trap("DateInterval requires that end is not earlier than start")
	}
	return DateInterval{start, end}
}

// DateIntervalInitStartDuration is `DateInterval(start:duration:)`.
func DateIntervalInitStartDuration(start Date, d float64) DateInterval {
	if d < 0 {
		Trap("DateInterval requires that duration is not negative")
	}
	return DateInterval{start, start + Date(d)}
}

// DateIntervalStart is `DateInterval.start`.
func DateIntervalStart(i DateInterval) Date { return i.Start }

// DateIntervalEnd is `DateInterval.end`.
func DateIntervalEnd(i DateInterval) Date { return i.End }

// DateIntervalDuration is `DateInterval.duration`.
func DateIntervalDuration(i DateInterval) float64 { return float64(i.End - i.Start) }

// DateIntervalContains is `DateInterval.contains(_:)`.
func DateIntervalContains(i DateInterval, d Date) bool { return i.Start <= d && d <= i.End }

// CalendarMatchingPolicy is Foundation `Calendar.MatchingPolicy`.
type CalendarMatchingPolicy int

// Calendar matching policies.
const (
	CalendarMatchingPolicyNextTime CalendarMatchingPolicy = iota
	CalendarMatchingPolicyNextTimePreservingSmallerComponents
	CalendarMatchingPolicyPreviousTimePreservingSmallerComponents
	CalendarMatchingPolicyStrict
)

// DateComponentsInitHourMinuteSecond is `DateComponents(hour:minute:second:)`.
func DateComponentsInitHourMinuteSecond(h, m, s *int) DateComponents {
	return DateComponents{Hour: h, Minute: m, Second: s}
}

// CalendarStartOfDayFor is `Calendar.startOfDay(for:)`.
func CalendarStartOfDayFor(c Calendar, d Date) Date {
	t := d.Time().In(c.TimeZone.Loc)
	return dateOf(time.Date(t.Year(), t.Month(), t.Day(), 0, 0, 0, 0, c.TimeZone.Loc))
}

// CalendarDateIntervalOfFor is `Calendar.dateInterval(of:for:)` for the units of a day or finer, and for months and years.
func CalendarDateIntervalOfFor(c Calendar, k CalendarComponent, d Date) *DateInterval {
	t := d.Time().In(c.TimeZone.Loc)
	var lo, hi time.Time
	switch k {
	case CalendarComponentYear:
		lo = time.Date(t.Year(), 1, 1, 0, 0, 0, 0, c.TimeZone.Loc)
		hi = lo.AddDate(1, 0, 0)
	case CalendarComponentMonth:
		lo = time.Date(t.Year(), t.Month(), 1, 0, 0, 0, 0, c.TimeZone.Loc)
		hi = lo.AddDate(0, 1, 0)
	case CalendarComponentDay:
		lo = time.Date(t.Year(), t.Month(), t.Day(), 0, 0, 0, 0, c.TimeZone.Loc)
		hi = time.Date(t.Year(), t.Month(), t.Day()+1, 0, 0, 0, 0, c.TimeZone.Loc)
	case CalendarComponentHour:
		lo = t.Truncate(time.Hour)
		if _, off := t.Zone(); off%3600 != 0 {
			lo = time.Date(t.Year(), t.Month(), t.Day(), t.Hour(), 0, 0, 0, c.TimeZone.Loc)
		}
		hi = lo.Add(time.Hour)
	case CalendarComponentMinute:
		lo = time.Date(t.Year(), t.Month(), t.Day(), t.Hour(), t.Minute(), 0, 0, c.TimeZone.Loc)
		hi = lo.Add(time.Minute)
	case CalendarComponentSecond:
		lo = time.Date(t.Year(), t.Month(), t.Day(), t.Hour(), t.Minute(), t.Second(), 0, c.TimeZone.Loc)
		hi = lo.Add(time.Second)
	default:
		return nil
	}
	r := DateInterval{dateOf(lo), dateOf(hi)}
	return &r
}

// CalendarNextDateAfterMatchingMatchingPolicy is `Calendar.nextDate(after:matching:matchingPolicy:)` for
// components of a time of day (hour, minute, second): the first moment after d at that local time.
func CalendarNextDateAfterMatchingMatchingPolicy(c Calendar, after Date, dc DateComponents, _ CalendarMatchingPolicy) *Date {
	if dc.Year != nil || dc.Month != nil || dc.Day != nil || dc.Weekday != nil {
		Trap("Calendar.nextDate supports only hour, minute and second components")
	}
	get := func(p *int) int {
		if p == nil {
			return 0
		}
		return *p
	}
	t := after.Time().In(c.TimeZone.Loc)
	for day := 0; day < 3; day++ {
		cand := time.Date(t.Year(), t.Month(), t.Day()+day, get(dc.Hour), get(dc.Minute), get(dc.Second), 0, c.TimeZone.Loc)
		if cand.After(t) {
			r := dateOf(cand)
			return &r
		}
	}
	return nil
}
