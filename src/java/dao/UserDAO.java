package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import model.User;

public class UserDAO {

    // 🔹 Đăng ký user mới (role mặc định là user)
    public boolean registerUser(User user) {
        boolean success = false;
        try {
            Connection conn = DBConnect.getConnection();
            String sql = "INSERT INTO users (username, password, fullname, email, role) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getFullname());
            ps.setString(4, user.getEmail());
            ps.setString(5, "user"); // 👈 role mặc định là user

            int row = ps.executeUpdate();
            success = row > 0;
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return success;
    }

    // 🔹 Kiểm tra username có tồn tại chưa
    public boolean checkUserExists(String username) {
        boolean exists = false;
        try {
            Connection conn = DBConnect.getConnection();
            String sql = "SELECT * FROM users WHERE username = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            exists = rs.next();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return exists;
    }

    // 🔹 Kiểm tra đăng nhập và lấy thông tin user (bao gồm role)
    public User checkLogin(String username, String password) {
    User user = null;
    try {
        Connection conn = DBConnect.getConnection();
        String sql = "SELECT * FROM users WHERE username = ? AND password = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, username);
        ps.setString(2, password);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            user = new User();
            user.setId(rs.getInt("id"));
            user.setUsername(rs.getString("username"));
            user.setFullname(rs.getString("fullname"));
            user.setEmail(rs.getString("email"));
            user.setRole(rs.getString("role")); // 🆕
        }

        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
    return user;
}

}
