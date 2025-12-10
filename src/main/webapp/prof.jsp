<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Apply for KYC</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #89f7fe 0%, #66a6ff 100%);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .form-container {
        background: rgba(255, 255, 255, 0.9);
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        width: 350px;
        animation: fadeIn 1s ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .form-container h2 {
        text-align: center;
        color: #333;
        margin-bottom: 25px;
    }

    .form-group {
        margin-bottom: 20px;
    }

    .form-group label {
        display: block;
        margin-bottom: 8px;
        color: #444;
    }

    .form-group input {
        width: 100%;
        padding: 10px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 14px;
    }

    .form-group input[readonly] {
        background: #f0f0f0;
        cursor: not-allowed;
    }

    .btn {
        width: 100%;
        padding: 12px;
        background: #4a90e2;
        color: #fff;
        font-weight: bold;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: background 0.3s ease;
    }

    .btn:hover {
        background: #357ABD;
    }
</style>

<script type="text/javascript">
    window.onload = function () {
        alert('Apply for KYC!');
    };
</script>
</head>
<body>

<%
    String cid = (String) session.getAttribute("cid");
    String accountno = request.getParameter("accountno");
    String name = request.getParameter("name");
    String aadhar = request.getParameter("aadhar");
%>

<div class="form-container">
    <h2>KYC Application</h2>
    <form action="UploadKyc" method="post" enctype="multipart/form-data">
        <div class="form-group">
            <label>Account Number</label>
            <input type="text" name="account_no" value="<%=accountno%>" readonly>
        </div>
        <div class="form-group">
            <label>Name</label>
            <input type="text" name="name" value="<%=name%>" readonly>
        </div>
        <div class="form-group">
            <input type="hidden" name="aadhar" value="<%=aadhar%>">
        </div>
        <div class="form-group">
            <label>Aadhar Number</label>
            <input type="text" name="image_proof" placeholder="Enter Aadhar Number" required>
        </div>
        <button type="submit" class="btn">Upload</button>
    </form>
</div>

</body>
</html>
