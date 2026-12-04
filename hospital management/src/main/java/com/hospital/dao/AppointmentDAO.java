package com.hospital.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.hospital.model.Appointment;
import com.hospital.util.DBConnection;

/** Database operations for the <code>appointment</code> table. */
public class AppointmentDAO {

    private static final String SELECT_BASE =
              "SELECT a.appointment_id, a.patient_id, a.doctor_id, a.appointment_date, "
            + "       a.appointment_time, a.reason, a.status, a.created_at, "
            + "       p.full_name AS patient_name, p.email AS patient_email, p.phone AS patient_phone, "
            + "       doc.doctor_name, doc.specialization, doc.consultation_fee, d.dept_name "
            + "FROM appointment a "
            + "JOIN patient p   ON a.patient_id = p.patient_id "
            + "JOIN doctor doc  ON a.doctor_id  = doc.doctor_id "
            + "LEFT JOIN department d ON doc.dept_id = d.dept_id ";

    /** Saves a new appointment request (status defaults to Pending). */
    public int bookAppointment(Appointment a) {
        String sql = "INSERT INTO appointment (patient_id, doctor_id, appointment_date, "
                   + "appointment_time, reason, status) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setInt(1, a.getPatientId());
            ps.setInt(2, a.getDoctorId());
            ps.setDate(3, Date.valueOf(a.getAppointmentDate()));
            ps.setString(4, a.getAppointmentTime());
            ps.setString(5, a.getReason());
            ps.setString(6, a.getStatus() == null || a.getStatus().isEmpty() ? "Pending" : a.getStatus());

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

    /** Changes the status of an appointment: Pending / Approved / Completed / Cancelled. */
    public boolean updateStatus(int appointmentId, String status) {
        String sql = "UPDATE appointment SET status = ? WHERE appointment_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, appointmentId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteAppointment(int appointmentId) {
        String sql = "DELETE FROM appointment WHERE appointment_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, appointmentId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Appointment> getAllAppointments() {
        return runQuery(SELECT_BASE + "ORDER BY a.appointment_id DESC");
    }

    public List<Appointment> getAppointmentsByPatient(int patientId) {
        return runQuery(SELECT_BASE + "WHERE a.patient_id = ? ORDER BY a.appointment_id DESC", patientId);
    }

    public List<Appointment> searchAppointments(String keyword) {
        String sql = SELECT_BASE
                   + "WHERE p.full_name LIKE ? OR doc.doctor_name LIKE ? OR a.status LIKE ? "
                   + "ORDER BY a.appointment_id DESC";
        List<Appointment> list = new ArrayList<>();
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

    public Appointment getAppointmentById(int appointmentId) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BASE + "WHERE a.appointment_id = ?")) {

            ps.setInt(1, appointmentId);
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

    public int countAppointments() {
        return count("SELECT COUNT(*) FROM appointment");
    }

    public int countByStatus(String status) {
        return count("SELECT COUNT(*) FROM appointment WHERE status = '" + status + "'");
    }

    public int countTodayAppointments() {
        return count("SELECT COUNT(*) FROM appointment WHERE appointment_date = CURDATE()");
    }

    public List<Appointment> getRecentAppointments(int limit) {
        List<Appointment> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     SELECT_BASE + "ORDER BY a.appointment_id DESC LIMIT ?")) {

            ps.setInt(1, limit);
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

    private int count(String sql) {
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

    private List<Appointment> runQuery(String sql) {
        return runQuery(sql, 0);
    }

    private List<Appointment> runQuery(String sql, int param) {
        List<Appointment> list = new ArrayList<>();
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

    private Appointment map(ResultSet rs) throws SQLException {
        Appointment a = new Appointment();
        a.setAppointmentId(rs.getInt("appointment_id"));
        a.setPatientId(rs.getInt("patient_id"));
        a.setDoctorId(rs.getInt("doctor_id"));
        a.setAppointmentDate(rs.getString("appointment_date"));
        a.setAppointmentTime(rs.getString("appointment_time"));
        a.setReason(rs.getString("reason"));
        a.setStatus(rs.getString("status"));
        a.setCreatedAt(rs.getString("created_at"));
        a.setPatientName(rs.getString("patient_name"));
        a.setPatientEmail(rs.getString("patient_email"));
        a.setPatientPhone(rs.getString("patient_phone"));
        a.setDoctorName(rs.getString("doctor_name"));
        a.setSpecialization(rs.getString("specialization"));
        a.setDeptName(rs.getString("dept_name"));
        a.setConsultationFee(rs.getDouble("consultation_fee"));
        return a;
    }
}
