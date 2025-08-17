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
import model.Account;

/**
 *
 * @author macbook
 */
@WebServlet(name ="LoginServlet", urlPatterns={"/LoginServlet"})
public class LoginServlet extends HttpServlet{
    
    private static final long serialVersionUID = 1L;
    private AccountDAO accountDAO;
    
    @Override
    public void init(){
        accountDAO = new AccountDAO();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        Account acc = new Account();
        acc.setUsername(username);
        acc.setPassword(password);
        
        try{
            if(accountDAO.checkLogin(acc)){
                HttpSession session = request.getSession();
                session.setAttribute("user", username);
                response.sendRedirect("home.jsp");
            }else{
                request.setAttribute("errorMessage", "Wrong username/password");
                request.getRequestDispatcher("Login/login.jsp").forward(request, response);
            }
        }catch(Exception e){
            e.printStackTrace();
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }
                
}
