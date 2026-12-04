package com.hospital.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.hospital.model.Doctor;
import com.hospital.util.DBConnection;

/** Database operations for the <code>doctor</code> table. */
public class DoctorDAO {

    private static final String SELECT_BASE =
              "SELECT doc.doctor_id, doc.doctor_name, doc.dept_id, doc.specialization, "
            + "       doc.email, doc.phone, doc.experience, doc.consultation_fee, "
            + "       doc.available_days, d.dept_name "
            + "FROM doctor doc LEFT JOIN department d ON doc.dept_id = d.dept_id ";

    public int addDoctor(Doctor doc) {
        String sql = "INSERT INTO doctor (doctor_name, dept_id, specialization, email, phone, "
                   + "experience, consultation_fee, available_days) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, doc.getDoctorName());
            if (doc.getDeptId() > 0) {
                ps.setInt(2, doc.getDeptId());
            } else {
                ps.setNull(2, java.sql.Types.INTEGER);
            }
            ps.setString(3, doc.getSpecialization());
            ps.setString(4, doc.getEmail());
            ps.setString(5, doc.getPhone());
            ps.setInt(6, doc.getExperience());
            ps.setDouble(7, doc.getConsultationFee());
            ps.setString(8, doc.getAvailableDays());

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

    public boolean updateDoctor(Doctor doc) {
        String sql = "UPDATE doctor SET doctor_name = ?, dept_id = ?, specialization = ?, email = ?, "
                   + "phone = ?, experience = ?, consultation_fee = ?, available_days = ? "
                   + "WHERE doctor_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, doc.getDoctorName());
            if (doc.getDeptId() > 0) {
                ps.setInt(2, doc.getDeptId());
            } else {
                ps.setNull(2, java.sql.Types.INTEGER);
            }
            ps.setString(3, doc.getSpecialization());
            ps.setString(4, doc.getEmail());
            ps.setString(5, doc.getPhone());
            ps.setInt(6, doc.getExperience());
            ps.setDouble(7, doc.getConsultationFee());
            ps.setString(8, doc.getAvailableDays());
            ps.setInt(9, doc.getDoctorId());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteDoctor(int doctorId) {
        String sql = "DELETE FROM doctor WHERE doctor_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, doctorId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Doctor> getAllDoctors() {
        return runQuery(SELECT_BASE + "ORDER BY doc.doctor_id DESC", 0);
    }

    public List<Doctor> getDoctorsByDepartment(int deptId) {
        return runQuery(SELECT_BASE + "WHERE doc.dept_id = ? ORDER BY doc.doctor_name", deptId);
    }

    public List<Doctor> searchDoctors(String keyword) {
        String sql = SELECT_BASE
                   + "WHERE doc.doctor_name LIKE ? OR doc.specialization LIKE ? OR d.dept_name LIKE ? "
                   + "ORDER BY doc.doctor_name";
        List<Doctor> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            String like = "%" + keyword + "%";
            ps.setString(1, like);
            ps.setString(2, like);
            ps.setString(3, like);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(map(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Doctor getDoctorById(int doctorId) {
        String sql = SELECT_BASE + "WHERE doc.doctor_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, doctorId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return map(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public int countDoctors() {
        String sql = "SELECT COUNT(*) FROM doctor";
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

    private List<Doctor> runQuery(String sql, int param) {
        List<Doctor> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if (param > 0) {
                ps.setInt(1, param);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(map(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    private Doctor map(ResultSet rs) throws SQLException {
        Doctor doc = new Doctor();
        doc.setDoctorId(rs.getInt("doctor_id"));
        doc.setDoctorName(rs.getString("doctor_name"));
        doc.setDeptId(rs.getInt("dept_id"));
        doc.setDeptName(rs.getString("dept_name"));
        doc.setSpecialization(rs.getString("specialization"));
        doc.setEmail(rs.getString("email"));
        doc.setPhone(rs.getString("phone"));
        doc.setExperience(rs.getInt("experience"));
        doc.setConsultationFee(rs.getDouble("consultation_fee"));
        doc.setAvailableDays(rs.getString("available_days"));
        return doc;
    }
}
