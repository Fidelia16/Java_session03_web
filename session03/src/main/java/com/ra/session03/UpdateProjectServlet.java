package com.ra.session03;

import com.ra.session03.entity.Project;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/editProject")
public class UpdateProjectServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        Project project = null;
        for (Project p : ProjectServlet.projects){
            if (p.getId() == id){
                project = p;
            }
        }
        req.setAttribute("project",project);
        req.getRequestDispatcher("editProject.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String descriptions = request.getParameter("descriptions");
        String image = request.getParameter("image");

        for(Project project : ProjectServlet.projects) {
            if(project.getId() == id) {
                project.setName(name);
                project.setDescriptions(descriptions);
                project.setImage(image);
            }
        }
        response.sendRedirect("projects");
    }
}
