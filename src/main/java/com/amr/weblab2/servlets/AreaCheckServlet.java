package com.amr.weblab2.servlets;

import com.amr.weblab2.model.CheckResult;
import com.amr.weblab2.model.AreaChecker;
import com.amr.weblab2.model.ValidationException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class AreaCheckServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        long startTime = System.nanoTime();

        try {
            double x = Double.parseDouble(request.getParameter("x").replace(',', '.'));
            double y = Double.parseDouble(request.getParameter("y").replace(',', '.'));
            double r = Double.parseDouble(request.getParameter("r").replace(',', '.'));

            AreaChecker.validate(x, y, r);

            boolean isHit = AreaChecker.checkHit(x, y, r);

            long endTime = System.nanoTime();
            long executionTime = endTime - startTime;

            CheckResult result = new CheckResult(x, y, r, isHit, executionTime);

            HttpSession session = request.getSession();
            List<CheckResult> results = (List<CheckResult>) session.getAttribute("results");
            if (results == null) {
                results = new ArrayList<>();
            }
            results.add(0, result);
            session.setAttribute("results", results);

            request.setAttribute("checkResult", result);
            request.setAttribute("language", request.getParameter("lang"));
            getServletContext().getRequestDispatcher("/result.jsp").forward(request, response);

        } catch (NumberFormatException | NullPointerException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid or missing parameters.");
        } catch (ValidationException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Validation failed: " + e.getMessage());
        }
    }
}