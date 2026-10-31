<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Company.aspx.cs"
    Inherits="Experiment_9Namespace.Company" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Company Placement Details</title>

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

        <h2>Company Placement Details</h2>

        <asp:GridView ID="GridView2"
            runat="server"
            AutoGenerateColumns="False"
            CssClass="grid"
            BorderWidth="1"
            CellPadding="8"
            EmptyDataText="No placement records found.">

            <Columns>

                <asp:BoundField DataField="PlacementId"
                    HeaderText="Placement ID" />

                <asp:BoundField DataField="CompanyName"
                    HeaderText="Company Name" />

                <asp:BoundField DataField="JobRole"
                    HeaderText="Job Role" />

                <asp:BoundField DataField="PackageLPA"
                    HeaderText="Package (LPA)"
                    DataFormatString="{0:N2}" />

                <asp:BoundField DataField="StudentId"
                    HeaderText="Student ID" />

                <asp:BoundField DataField="EnrollmentNo"
                    HeaderText="Enrollment No" />

                <asp:BoundField DataField="StudentName"
                    HeaderText="Student Name" />

                <asp:BoundField DataField="Department"
                    HeaderText="Department" />

            </Columns>

        </asp:GridView>

        <br /><br />

        <hr />

        <h2>Company Placement Summary</h2>

        <asp:GridView ID="GridView2"
            runat="server"
            AutoGenerateColumns="False"
            CssClass="grid"
            BorderWidth="1"
            CellPadding="8"
            EmptyDataText="No company summary available.">

            <Columns>

                <asp:BoundField DataField="CompanyName"
                    HeaderText="Company Name" />

                <asp:BoundField DataField="TotalStudents"
                    HeaderText="Total Students Selected" />

                <asp:BoundField DataField="AveragePackage"
                    HeaderText="Average Package (LPA)"
                    DataFormatString="{0:N2}" />

                <asp:BoundField DataField="HighestPackage"
                    HeaderText="Highest Package (LPA)"
                    DataFormatString="{0:N2}" />

            </Columns>

        </asp:GridView>

        <br /><br />

        <a href="Default.aspx">
            Back to Student Details
        </a>

    </form>
</body>
</html>