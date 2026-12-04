package com.hospital.servlet;

import java.io.IOException;

import com.hospital.dao.DepartmentDAO;
import com.hospital.model.Department;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/** Admin actions for departments : add, update and delete. */
@WebServlet("/DepartmentServlet")
public class DepartmentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final DepartmentDAO dao = new DepartmentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/departments.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = LoginServlet.safe(request.getParameter("action"));
        String deptName = LoginServlet.safe(request.getParameter("deptName"));
        String description = LoginServlet.safe(request.getParameter("description"));

        boolean ok;
        String message;

        if ("delete".equals(action)) {
            int deptId = ServletUtil.parseInt(request.getParameter("deptId"));
            ok = dao.deleteDepartment(deptId);
            message = ok ? "Department deleted successfully."
                         : "Unable to delete the department.";
        } else if ("update".equals(action)) {
            Department d = new Department();
            d.setDeptId(ServletUtil.parseInt(request.getParameter("deptId")));
            d.setDeptName(deptName);
            d.setDescription(description);
            ok = dao.updateDepartment(d);
            message = ok ? "Department updated successfully."
                         : "Unable to update the department.";
        } else { /* add */
            if (deptName.isEmpty()) {
                ServletUtil.flash(request, false, "Department name is required.");
                ServletUtil.redirect(request, response, "/admin/departments.jsp");
                return;
            }
            if (dao.nameExists(deptName)) {
                ServletUtil.flash(request, false, "Department '" + deptName + "' already exists.");
                ServletUtil.redirect(request, response, "/admin/departments.jsp");
                return;
            }
            Department d = new Department();
            d.setDeptName(deptName);
            d.setDescription(description);
            ok = dao.addDepartment(d) > 0;
            message = ok ? "Department added successfully."
                         : "Unable to add the department.";
        }

        ServletUtil.flash(request, ok, message);
        ServletUtil.redirect(request, response, "/admin/departments.jsp");
    }
}
