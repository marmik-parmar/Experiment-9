<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs"
    Inherits="Experiment_9Namespace.Default" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Student Placement Dashboard</title>

    <style>
        body {
            font-family: Arial;
            margin: 30px;
            background-color: #f4f6f9;
        }

        h2 {
            color: #243b55;
        }

        .grid {
            margin-top: 15px;
            border-collapse: collapse;
            background-color: white;
        }

        .grid th {
            background-color: #243b55;
            color: white;
            padding: 10px;
        }

        .grid td {
            padding: 10px;
            text-align: center;
        }

        a {
            color: blue;
            font-weight: bold;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <h2>Student Placement Dashboard</h2>

        <asp:GridView ID="GridView1"
            runat="server"
            AutoGenerateColumns="False"
            CssClass="grid"
            BorderWidth="1"
            CellPadding="8"
            EmptyDataText="No student records found.">

            <Columns>

                <asp:BoundField DataField="StudentId"
                    HeaderText="Student ID" />

                <asp:BoundField DataField="EnrollmentNo"
                    HeaderText="Enrollment No" />

                <asp:BoundField DataField="StudentName"
                    HeaderText="Student Name" />

                <asp:BoundField DataField="Department"
                    HeaderText="Department" />

                <asp:BoundField DataField="PassingYear"
                    HeaderText="Passing Year" />

                <asp:BoundField DataField="PlacementStatus"
                    HeaderText="Placement Status" />

            </Columns>

        </asp:GridView>

        <br /><br />

        <a href="Companys.aspx">
            View Company Placement Details
        </a>

    </form>
</body>
</html>