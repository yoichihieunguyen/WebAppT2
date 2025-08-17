/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.util.Date;

/**
 *
 * @author macbook
 */
public class Customer {
    private String id, name, email, tel;
    private Date dateOfBirth;
    private Account acc;
    
    public Customer(){
        super();
    }
    
    public Customer(String name, Date dateOfBirth, String email, String tel){
        super();
        this.name = name;
        this.dateOfBirth = dateOfBirth;
        this.email = email;
        this.tel = tel;
    }
    
    public String getId(){
        return id;
    }
    
    public void setId(String id){
        this.id = id;
    }
    
    public String getEmail(){
        return email;
    }
    
    public void setEmail(String email){
        this.email = email;
    }
            

    public String getName(){
        return name;
    }
    
    public void setName(String name){
        this.name = name;
    }
    
    public String getTel(){
        return tel;
    }
    
    public void setTel(String tel){
        this.tel = tel;
    }
    
    public Date getDOB(){
        return dateOfBirth;
    }
    
    public void setDOB(Date dateOfBirth){
        this.dateOfBirth = dateOfBirth;
    }
    
    public void setAcc(Account acc){
        this.acc = acc;
    }
    
    public Account getAcc(){
        return acc;
    }
}
