package com.hospital.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.hospital.model.Department;
import com.hospital.util.DBConnection;

/** Database operations for the <code>department</code> table. */
public class DepartmentDAO {

    public int addDepartment(Department d) {
        String sql = "INSERT INTO department (dept_name, description) VALUES (?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, d.getDeptName());
            ps.setString(2, d.getDescription());

            if (ps.executeUpdate() > 0) {
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    if (keys.next()) {
                        return keys.getInt(1);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    public boolean updateDepartment(Department d) {
        String sql = "UPDATE department SET dept_name = ?, description = ? WHERE dept_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, d.getDeptName());
            ps.setString(2, d.getDescription());
            ps.setInt(3, d.getDeptId());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteDepartment(int deptId) {
        String sql = "DELETE FROM department WHERE dept_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, deptId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    /** All departments along with the number of doctors working in each one. */
    public List<Department> getAllDepartments() {
        String sql = "SELECT d.dept_id, d.dept_name, d.description, "
                   + "       COUNT(doc.doctor_id) AS doctor_count "
                   + "FROM department d "
                   + "LEFT JOIN doctor doc ON d.dept_id = doc.dept_id "
                   + "GROUP BY d.dept_id, d.dept_name, d.description "
                   + "ORDER BY d.dept_name";
        List<Department> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Department d = new Department();
                d.setDeptId(rs.getInt("dept_id"));
                d.setDeptName(rs.getString("dept_name"));
                d.setDescription(rs.getString("description"));
                d.setDoctorCount(rs.getInt("doctor_count"));
                list.add(d);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Department getDepartmentById(int deptId) {
        String sql = "SELECT * FROM department WHERE dept_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, deptId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Department d = new Department();
                    d.setDeptId(rs.getInt("dept_id"));
                    d.setDeptName(rs.getString("dept_name"));
                    d.setDescription(rs.getString("description"));
                    return d;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean nameExists(String deptName) {
        String sql = "SELECT 1 FROM department WHERE dept_name = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, deptName);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public int countDepartments() {
        String sql = "SELECT COUNT(*) FROM department";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}
