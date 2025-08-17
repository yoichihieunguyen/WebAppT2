/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import dao.AccountDAO;
import java.util.Date;
import model.Account;
import model.Customer;

/**
 *
 * @author macbook
 */
@WebServlet(name ="RegisterServlet", urlPatterns={"/RegisterServlet"})
public class RegisterServlet extends HttpServlet {
    private AccountDAO accDAO;
    
    public void init(){
        accDAO = new AccountDAO();
    }
    
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException{
        
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String tel = req.getParameter("tel");
        String dobStr = req.getParameter("dob");
        
        try{
            Date dob = java.sql.Date.valueOf(dobStr);
            
            Account acc = new Account();
            acc.setUsername(username);
            acc.setPassword(password);
            
            Customer cus = new Customer();
            cus.setName(name);
            cus.setEmail(email);
            cus.setTel(tel);
            cus.setDOB(dob);
            cus.setAcc(acc);
            
            boolean success =  accDAO.register(cus);
            
            if(success){
                req.setAttribute("msg", "Register successfully");
                req.getRequestDispatcher("Register/register.jsp").forward(req, resp);
            }else{
                req.setAttribute("error", "Failed! Username has already exist");
                req.getRequestDispatcher("Register/register.jsp").forward(req, resp);
            }
        }catch(Exception e){
            e.printStackTrace();
            req.getRequestDispatcher("Register/register.jsp").forward(req, resp);
        }
    }
}

