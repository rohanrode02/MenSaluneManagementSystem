package com.salon.service;

import com.salon.dao.AppointmentDAO;
import com.salon.model.Appointment;
import java.util.List;

public class AppointmentService {
    AppointmentDAO dao = new AppointmentDAO();

    public List<String> getAllServiceNames() {
        return dao.getAllServiceNames();
    }

    public boolean bookAppointment(Appointment appt) {
        return dao.saveAppointment(appt);
    }
}
