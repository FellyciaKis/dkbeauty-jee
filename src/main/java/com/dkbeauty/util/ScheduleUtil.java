package com.dkbeauty.util;

import com.dkbeauty.model.Appointment;

import java.time.LocalDateTime;

public class ScheduleUtil {
    public static boolean overlaps(LocalDateTime start1, LocalDateTime end1, LocalDateTime start2, LocalDateTime end2) {
        return start1.isBefore(end2) && start2.isBefore(end1);
    }

    public static LocalDateTime endOf(LocalDateTime start, int durationMinutes) {
        return start.plusMinutes(durationMinutes);
    }

    public static LocalDateTime endOf(Appointment a) {
        return a.getStartDateTime().plusMinutes(a.getDurationMinutes());
    }
}
