package com.ra.session03;

import com.ra.session03.entity.Project;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/addProject")
public class AddProjectServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html");
        resp.setCharacterEncoding("UTF-8");
        req.getRequestDispatcher("addProject.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("name");
        String descriptions = request.getParameter("descriptions");
        String image = request.getParameter("image");
        int id ;
        if(ProjectServlet.projects.isEmpty()){
            id = 1;
        }else {
            id = ProjectServlet.projects.get(ProjectServlet.projects.size()-1).getId() + 1;
        }
        Project newProject = new Project(id, name, descriptions, image);
        ProjectServlet.projects.add(newProject);
        response.sendRedirect("projects");
    }
}