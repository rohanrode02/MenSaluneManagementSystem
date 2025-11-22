package com.salon.service;

import com.salon.dao.ContactDAO;
import com.salon.model.Contact;

public class ContactService {
    
    private ContactDAO contactDAO = new ContactDAO();
    
    public Contact getContactDetails() {
        return contactDAO.getContact();
    }

    public boolean updateContact(Contact contact) {
        return contactDAO.updateContact(contact);
    }
}
