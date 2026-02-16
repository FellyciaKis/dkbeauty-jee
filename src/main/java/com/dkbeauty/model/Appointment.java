package com.dkbeauty.model;

import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "appointments")
public class Appointment {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    private User client;

    @ManyToOne
    private ServiceItem service;

    @ManyToOne
    private Employee employee;

    @Column(name = "start_date_time")  // <- Obligatoire si le champ DB s'appelle start_date_time
    private LocalDateTime startDateTime;
    private int durationMinutes;
    private String status; // PENDING / CONFIRMED / CANCELLED / COMPLETED

    public Appointment() {}

    public Appointment(User client, ServiceItem service, LocalDateTime startDateTime, int durationMinutes, String status) {
        this.client = client; this.service = service; this.startDateTime = startDateTime; this.durationMinutes = durationMinutes; this.status = status;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public User getClient() { return client; }
    public void setClient(User client) { this.client = client; }
    public ServiceItem getService() { return service; }
    public void setService(ServiceItem service) { this.service = service; }
    public Employee getEmployee() { return employee; }
    public void setEmployee(Employee employee) { this.employee = employee; }
    public LocalDateTime getStartDateTime() { return startDateTime; }
    public void setStartDateTime(LocalDateTime startDateTime) { this.startDateTime = startDateTime; }
    public int getDurationMinutes() { return durationMinutes; }
    public void setDurationMinutes(int durationMinutes) { this.durationMinutes = durationMinutes; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
