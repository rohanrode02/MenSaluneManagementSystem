package com.salon.model;

public class Appointment {
    private int id;
    private String name;
    private String phone;
    private String email;
    private String serviceName;
    private String date;
    private String time;
    private String status; // ✅ नवीन field जोडले आहे

    // --- Getters and Setters ---
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getServiceName() { return serviceName; }
    public void setServiceName(String serviceName) { this.serviceName = serviceName; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public String getTime() { return time; }
    public void setTime(String time) { this.time = time; }

    // ✅ नवीन getter आणि setter
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
