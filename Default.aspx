<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="DietPlanner._Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DietPlanner</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: LightSteelBlue;
            margin: 0;
            padding: 30px 15px;
            color: DarkSlateGray;
        }
        .container {
            max-width: 900px;
            margin: 0 auto;
            background-color: White;
            padding: 25px 30px;
            border-radius: 10px;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.08);
        }
        h2 {
            margin-top: 0;
            margin-bottom: 20px;
            color: Black;
            border-bottom: 2px solid LightGray;
            padding-bottom: 10px;
        }
        .form-row {
            margin-bottom: 14px;
        }
        .form-row label {
            display: inline-block;
            width: 170px;
            font-weight: bold;
        }
        .form-row input[type="text"],
        .form-row select {
            width: 240px;
            padding: 7px 10px;
            border: 1px solid Silver;
            border-radius: 6px;
            font-size: 14px;
            background-color: White;
        }
        .btn-create {
            background-color: RoyalBlue;
            color: White;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
        }
        .btn-create:hover {
            background-color: MediumBlue;
        }
        .summary-box {
            margin-top: 20px;
            margin-bottom: 18px;
            padding: 12px 15px;
            background-color: AliceBlue;
            border-left: 4px solid RoyalBlue;
            border-radius: 4px;
            font-weight: bold;
        }
        .plan-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        .plan-table th {
            background-color: SlateGray;
            color: White;
            padding: 10px;
            text-align: left;
        }
        .plan-table td {
            border: 1px solid LightGray;
            padding: 10px;
        }
        .plan-table tr:nth-child(even) {
            background-color: WhiteSmoke;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>1-Week Meal Plan</h2>

            <div class="form-row">
                <label>Age:</label>
                <asp:TextBox ID="txtAge" runat="server"></asp:TextBox>
            </div>

            <div class="form-row">
                <label>Height (cm):</label>
                <asp:TextBox ID="txtHeight" runat="server"></asp:TextBox>
            </div>

            <div class="form-row">
                <label>Current Weight (kg):</label>
                <asp:TextBox ID="txtWeight" runat="server"></asp:TextBox>
            </div>

            <div class="form-row">
                <label>Target Weight (kg):</label>
                <asp:TextBox ID="txtTargetWeight" runat="server"></asp:TextBox>
            </div>

            <div class="form-row">
                <label>Gender:</label>
                <asp:DropDownList ID="ddlGender" runat="server">
                    <asp:ListItem Value="">-- Select --</asp:ListItem>
                    <asp:ListItem Value="Male">Male</asp:ListItem>
                    <asp:ListItem Value="Female">Female</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="form-row">
                <label>Activity:</label>
                <asp:DropDownList ID="ddlActivity" runat="server">
                    <asp:ListItem Value="">-- Select --</asp:ListItem>
                    <asp:ListItem Value="1.2">Low (1.2)</asp:ListItem>
                    <asp:ListItem Value="1.375">Light (1.375)</asp:ListItem>
                    <asp:ListItem Value="1.55">Medium (1.55)</asp:ListItem>
                    <asp:ListItem Value="1.725">High (1.725)</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="form-row">
                <label>Exclude Food:</label>
                <asp:DropDownList ID="ddlExcludeKeyword" runat="server">
                    <asp:ListItem Value="">None</asp:ListItem>
                    <asp:ListItem Value="Chicken">Chicken</asp:ListItem>
                    <asp:ListItem Value="Egg">Egg</asp:ListItem>
                    <asp:ListItem Value="Yogurt">Yogurt</asp:ListItem>
                    <asp:ListItem Value="Rice">Rice</asp:ListItem>
                    <asp:ListItem Value="Tofu">Tofu</asp:ListItem>
                    <asp:ListItem Value="Banana">Banana</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="form-row">
                <asp:Button ID="btnGeneratePlan" runat="server" CssClass="btn-create" Text="Create Plan" OnClick="btnGeneratePlan_Click" />
            </div>

            <div class="summary-box">
                <asp:Label ID="lblSummary" runat="server" Text="Enter your details and click Create Plan."></asp:Label>
            </div>

            <asp:GridView ID="gvWeeklyPlan" runat="server" CssClass="plan-table"></asp:GridView>
        </div>
    </form>
</body>
</html>