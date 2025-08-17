package dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import model.Account;
import model.Customer;

public class AccountDAO extends DAO {

    public AccountDAO() {
        super();
    }

    public boolean checkLogin(Account acc) {
        boolean res = false;
        String sql = "SELECT id, username FROM account WHERE username = ? AND password = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, acc.getUsername());
            ps.setString(2, acc.getPassword());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    acc.setId(rs.getInt("id"));
                    acc.setUsername(rs.getString("username"));
                    res = true;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;
    }
    
    public boolean register(Customer customer){
        String sqlAcc = "INSERT INTO account(username, password) VALUES(?, ?)";
        String sqlCus = "INSERT INTO customer(name, email, tel, dateOfBirth, accId) VALUES(?, ?, ?, ?, ?)";
        
        try{
            con.setAutoCommit(false);
            
            try(PreparedStatement psAcc = con.prepareStatement(sqlAcc, PreparedStatement.RETURN_GENERATED_KEYS)){
                psAcc.setString(1, customer.getAcc().getUsername());
                psAcc.setString(2, customer.getAcc().getPassword());
                
                int rows = psAcc.executeUpdate();
                if(rows==0){
                    con.rollback();
                    return false;
                }
                
                int accId = -1;
                try(ResultSet rs = psAcc.getGeneratedKeys()){
                    if(rs.next()){
                        accId = rs.getInt(1);
                    }
                }
                
                try(PreparedStatement psCus = con.prepareStatement(sqlCus)){
                    psCus.setString(1, customer.getName());
                    psCus.setString(2, customer.getEmail());
                    psCus.setString(3, customer.getTel());
                    psCus.setDate(4, new java.sql.Date(customer.getDOB().getTime()));
                    psCus.setInt(5, accId);
                    
                    int rowsCus = psCus.executeUpdate();
                    if(rowsCus > 0){
                        con.commit();
                        return true;
                    }else{
                        con.rollback();
                        return false;
                    }
                }
            }
            
        }catch(Exception e){
            e.printStackTrace();
            return false;
        }finally{
            try{
                con.setAutoCommit(true);
            }catch(Exception e){}
        }
    }
}
