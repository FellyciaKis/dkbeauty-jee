package com.dkbeauty.model;

import javax.persistence.*;
import java.util.List;

@Entity
@Table(name = "employees")
public class Employee {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String name;

    @ManyToMany
    @JoinTable(name = "employee_service",
        joinColumns = @JoinColumn(name = "employee_id"),
        inverseJoinColumns = @JoinColumn(name = "service_id"))
    private List<ServiceItem> specialties;

    private int availableFromHour;
    private int availableToHour;

    public Employee() {}

    public Employee(String name, List<ServiceItem> specialties, int availableFromHour, int availableToHour) {
        this.name = name;
        this.specialties = specialties;
        this.availableFromHour = availableFromHour;
        this.availableToHour = availableToHour;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public List<ServiceItem> getSpecialties() { return specialties; }
    public void setSpecialties(List<ServiceItem> specialties) { this.specialties = specialties; }
    public int getAvailableFromHour() { return availableFromHour; }
    public void setAvailableFromHour(int availableFromHour) { this.availableFromHour = availableFromHour; }
    public int getAvailableToHour() { return availableToHour; }
    public void setAvailableToHour(int availableToHour) { this.availableToHour = availableToHour; }
}
