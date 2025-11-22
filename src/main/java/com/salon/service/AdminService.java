package com.salon.service;

import com.salon.dao.AdminDAO;

public class AdminService {
    private AdminDAO adminDAO = new AdminDAO();

    public boolean login(String username, String password) {
        return adminDAO.validateAdmin(username, password);
    }
}
