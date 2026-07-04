<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // ── Retrieve attributes set by TollServlet ──
    String error           = (String) request.getAttribute("error");
    String vehicleClass    = (String) request.getAttribute("vehicleClass");
    String journeyType     = (String) request.getAttribute("journeyType");
    String baseFare        = (String) request.getAttribute("baseFare");
    String discountApplied = (String) request.getAttribute("discountApplied");
    String exemptionStatus = (String) request.getAttribute("exemptionStatus");
    String finalFare       = (String) request.getAttribute("finalFare");
    String cashPaid        = (String) request.getAttribute("cashPaid");
    String changeReturned  = (String) request.getAttribute("changeReturned");
    String paymentStatus   = (String) request.getAttribute("paymentStatus");
    Boolean isExempt       = (Boolean) request.getAttribute("isExempt");

    // ── Determine vehicle icon ──
    String vehicleIcon = "🚗";
    if (vehicleClass != null) {
        switch (vehicleClass) {
            case "Car":        vehicleIcon = "🚗"; break;
            case "LCV":        vehicleIcon = "🚐"; break;
            case "Bus/Truck":  vehicleIcon = "🚌"; break;
            case "Multi-Axle": vehicleIcon = "🚛"; break;
        }
    }

    // ── Determine journey icon ──
    String journeyIcon = "➡️";
    if (journeyType != null) {
        switch (journeyType) {
            case "One Way":      journeyIcon = "➡️"; break;
            case "Return Trip":  journeyIcon = "🔄"; break;
            case "Monthly Pass": journeyIcon = "📅"; break;
        }
    }

    // ── Payment status CSS class ──
    String statusClass = "warning";
    String statusIcon  = "⚠️";
    if ("Payment Successful".equals(paymentStatus)) {
        statusClass = "success";
        statusIcon  = "✅";
    } else if ("Insufficient Cash".equals(paymentStatus)) {
        statusClass = "danger";
        statusIcon  = "❌";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Toll Fare Receipt — View your computed highway toll fare, payment status, and change breakdown.">
    <title>Toll Receipt | Highway Toll Fare Computation</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🧾</text></svg>">
</head>
<body>

    <!-- ═══ Header ═══ -->
    <header class="header">
        <div class="header-content">
            <div class="header-badge">
                🧾 Toll Fare Receipt
            </div>
            <h1>Fare <span>Computed</span></h1>
            <p>Your toll fare has been calculated. Review the receipt below.</p>
        </div>
    </header>

    <!-- ═══ Highway Bar ═══ -->
    <div class="highway-bar" aria-hidden="true">
        <div class="highway-road"></div>
    </div>

    <!-- ═══ Result Content ═══ -->
    <main class="result-container">

        <% if (error != null) { %>
            <!-- ═══ Error State ═══ -->
            <div class="error-card">
                <div class="error-icon">⚠️</div>
                <h3>Validation Error</h3>
                <p><%= error %></p>
                <a href="index.html" class="btn-back">
                    ← Go Back &amp; Fix
                </a>
            </div>
        <% } else { %>
            <!-- ═══ Receipt Card ═══ -->
            <div class="receipt-card">

                <!-- Receipt Header -->
                <div class="receipt-header">
                    <h2>🛣️ Highway Toll Receipt</h2>
                    <p>National Highway Toll Plaza • Automated Fare System</p>
                </div>

                <!-- Receipt Body -->
                <div class="receipt-body">

                    <!-- Vehicle Type -->
                    <div class="receipt-row">
                        <span class="receipt-label">
                            <span class="row-icon"><%= vehicleIcon %></span>
                            Vehicle Type
                        </span>
                        <span class="receipt-value"><%= vehicleClass %></span>
                    </div>

                    <!-- Journey Type -->
                    <div class="receipt-row">
                        <span class="receipt-label">
                            <span class="row-icon"><%= journeyIcon %></span>
                            Journey Type
                        </span>
                        <span class="receipt-value"><%= journeyType %></span>
                    </div>

                    <!-- Base Fare -->
                    <div class="receipt-row">
                        <span class="receipt-label">
                            <span class="row-icon">💵</span>
                            Base Fare
                        </span>
                        <span class="receipt-value">₹<%= baseFare %></span>
                    </div>

                    <!-- Discount Applied -->
                    <div class="receipt-row">
                        <span class="receipt-label">
                            <span class="row-icon">🏷️</span>
                            Discount Applied
                        </span>
                        <span class="receipt-value"><%= discountApplied %></span>
                    </div>

                    <!-- Exemption Status -->
                    <div class="receipt-row">
                        <span class="receipt-label">
                            <span class="row-icon">🛡️</span>
                            Exemption Status
                        </span>
                        <span class="receipt-value">
                            <% if (isExempt != null && isExempt) { %>
                                <span class="exemption-badge exempt">✔ <%= exemptionStatus %></span>
                            <% } else { %>
                                <span class="exemption-badge not-exempt"><%= exemptionStatus %></span>
                            <% } %>
                        </span>
                    </div>

                    <!-- ── Final Fare (Highlighted) ── -->
                    <div class="receipt-row highlight">
                        <span class="receipt-label">
                            <span class="row-icon">🧾</span>
                            Final Fare
                        </span>
                        <span class="receipt-value">₹<%= finalFare %></span>
                    </div>

                    <!-- Cash Paid -->
                    <div class="receipt-row">
                        <span class="receipt-label">
                            <span class="row-icon">💰</span>
                            Cash Paid
                        </span>
                        <span class="receipt-value">₹<%= cashPaid %></span>
                    </div>

                    <!-- Change Returned -->
                    <div class="receipt-row">
                        <span class="receipt-label">
                            <span class="row-icon">🔁</span>
                            Change Returned
                        </span>
                        <span class="receipt-value">₹<%= changeReturned %></span>
                    </div>

                </div>

                <!-- Payment Status Badge -->
                <div class="payment-status <%= statusClass %>">
                    <span class="status-icon"><%= statusIcon %></span>
                    <%= paymentStatus %>
                </div>

                <!-- Receipt Footer -->
                <div class="receipt-footer">
                    <a href="index.html" class="btn-back" id="calculateAnotherBtn">
                        🧮 Calculate Another Fare
                    </a>
                </div>

            </div>
        <% } %>

    </main>

    <!-- ═══ Footer ═══ -->
    <footer class="footer">
        <div class="footer-content">
            <div class="footer-logo">🛣️ Highway <span>TollCompute</span></div>
            <p>PS-08 — Highway Toll Fare Computation by Vehicle Class</p>
            <p>Logistics &amp; Supply Chain • Transport &amp; Infrastructure</p>
            <div class="footer-tech">
                <span>Jakarta Servlet</span>
                <span>JSP</span>
                <span>Apache Tomcat</span>
                <span>HTML5</span>
                <span>CSS3</span>
                <span>JavaScript</span>
            </div>
        </div>
    </footer>

</body>
</html>
