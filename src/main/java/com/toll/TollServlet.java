package com.toll;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class TollServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private double getBaseFare(String vehicle) {
        switch (vehicle) {
            case "Car": return 100;
            case "LCV": return 150;
            case "Bus/Truck": return 250;
            case "Multi-Axle": return 400;
            default: return -1;
        }
    }
    private double calculateFare(double fare, String journey) {
        if ("Return Trip".equals(journey))
            return fare * 2 * 0.9;
        if ("Monthly Pass".equals(journey))
            return fare * 20;
        return fare;
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String vehicle = request.getParameter("vehicleClass");
        String journey = request.getParameter("journeyType");
        if (vehicle == null || journey == null) {
            request.setAttribute("error", "Invalid Input");
            request.getRequestDispatcher("result.jsp").forward(request, response);
            return;
        }
        double fare = getBaseFare(vehicle);
        if (fare == -1) {
            request.setAttribute("error", "Invalid Vehicle");
            request.getRequestDispatcher("result.jsp").forward(request, response);
            return;
        }
        fare = calculateFare(fare, journey);
        boolean exempt = request.getParameter("emergency") != null
                      || request.getParameter("government") != null;
        if (exempt)
            fare = 0;
        double cash = 0;
        String status;
        double change = 0;
        try {
            cash = Double.parseDouble(request.getParameter("cashPaid"));

            if (cash < fare)
                status = "Insufficient Cash";
            else {
                change = cash - fare;
                status = "Payment Successful";
            }

        } catch (Exception e) {
            status = "Invalid Cash Amount";
        }
        request.setAttribute("vehicleClass", vehicle);
        request.setAttribute("journeyType", journey);
        request.setAttribute("finalFare", String.format("%.2f", fare));
        request.setAttribute("cashPaid", String.format("%.2f", cash));
        request.setAttribute("changeReturned", String.format("%.2f", change));
        request.setAttribute("paymentStatus", status);
        request.setAttribute("isExempt", exempt);

        request.getRequestDispatcher("result.jsp").forward(request, response);
    }
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.html");
    }
}