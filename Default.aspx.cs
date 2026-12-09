using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace DietPlanner
{
    public partial class _Default : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["DietPlannerConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnGeneratePlan_Click(object sender, EventArgs e)
        {
            int age;
            double height;
            double weight;
            double targetWeight;
            double activity;

           
            if (int.TryParse(txtAge.Text, out age) == false ||
                double.TryParse(txtHeight.Text, out height) == false ||
                double.TryParse(txtWeight.Text, out weight) == false ||
                double.TryParse(txtTargetWeight.Text, out targetWeight) == false ||
                double.TryParse(ddlActivity.SelectedValue, out activity) == false ||
                ddlGender.SelectedValue == "" ||
                age < 15 || age > 80 ||
                height <= 0 || weight <= 0 || targetWeight <= 0)
            {
                lblSummary.Text = "Age must be between 15 and 80, and all fields must have valid positive numbers.";
                return;
            }

            
            double bmr = (10 * weight) + (6.25 * height) - (5 * age);
            if (ddlGender.SelectedValue == "Male")
            {
                bmr = bmr + 5;
            }
            else
            {
                bmr = bmr - 161;
            }

            
            double tdee = bmr * activity;
            int dailyCal = (int)(tdee - 500);
            if (weight <= targetWeight)
            {
                dailyCal = (int)tdee;
            }
            if (dailyCal < 1300)
            {
                dailyCal = 1300;
            }

            
            SqlConnection conn = new SqlConnection(connStr);
            string sql = "SELECT FoodName, Calories FROM dbo.Food WHERE IsActive = 1 AND (@Ex = '' OR FoodName NOT LIKE '%' + @Ex + '%')";
            SqlCommand cmd = new SqlCommand(sql, conn);
            cmd.Parameters.AddWithValue("@Ex", ddlExcludeKeyword.SelectedValue);

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable foodDt = new DataTable();
            da.Fill(foodDt);

            if (foodDt.Rows.Count == 0)
            {
                lblSummary.Text = "No food items available.";
                return;
            }

            
            DataTable planDt = new DataTable();
            planDt.Columns.Add("Day");
            planDt.Columns.Add("Breakfast");
            planDt.Columns.Add("Lunch");
            planDt.Columns.Add("Dinner");
            planDt.Columns.Add("Total Calories");

            int foodIndex = 0;
            int totalFoods = foodDt.Rows.Count;

            for (int day = 1; day <= 7; day++)
            {
                DataRow bRow = foodDt.Rows[foodIndex % totalFoods];
                string bName = bRow["FoodName"].ToString();
                int bCal = Convert.ToInt32(bRow["Calories"]);
                foodIndex++;

                DataRow lRow = foodDt.Rows[foodIndex % totalFoods];
                string lName = lRow["FoodName"].ToString();
                int lCal = Convert.ToInt32(lRow["Calories"]);
                foodIndex++;

                DataRow dRow = foodDt.Rows[foodIndex % totalFoods];
                string dName = dRow["FoodName"].ToString();
                int dCal = Convert.ToInt32(dRow["Calories"]);
                foodIndex++;

                int dayCal = bCal + lCal + dCal;

                planDt.Rows.Add(
                    "Day " + day,
                    bName + " (" + bCal + " kcal)",
                    lName + " (" + lCal + " kcal)",
                    dName + " (" + dCal + " kcal)",
                    dayCal + " kcal"
                );
            }

            lblSummary.Text = "Current: " + weight + " kg -> Target: " + targetWeight + " kg | Daily Target: " + dailyCal + " kcal | Weekly Target: " + (dailyCal * 7) + " kcal";
            gvWeeklyPlan.DataSource = planDt;
            gvWeeklyPlan.DataBind();
        }
    }
}