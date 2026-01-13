require 'rails_helper'

RSpec.describe "Salary Calculation", type: :request do
  let!(:employee) do
    Employee.create!(
      full_name: "John Doe",
      job_title: "Software Engineer",
      country: "India",
      salary: 100000
    )
  end
  describe "GET /employees/:id/salary" do
    context "India employee" do
      it "calculates 10% deduction" do
        get "/employees/#{employee.id}/salary"

        json = JSON.parse(response.body)
        expect(json["gross_salary"]).to eq("100000.0")
        expect(json["deduction"]).to eq("10000.0")
        expect(json["net_salary"]).to eq("90000.0")
      end
    end

    context "United States employee" do
      let!(:us_employee) do
        Employee.create!(
          full_name: "US Emp",
          job_title: "Manager",
          country: "United States",
          salary: 100000
        )
      end

      it "calculates 12% deduction" do
        get "/employees/#{us_employee.id}/salary"

        json = JSON.parse(response.body)
        expect(json["gross_salary"]).to eq("100000.0")
        expect(json["deduction"]).to eq("12000.0")
        expect(json["net_salary"]).to eq("88000.0")
      end
    end

    context "Other country employee" do
      let!(:fr_employee) do
        Employee.create!(
          full_name: "FR Emp",
          job_title: "Designer",
          country: "France",
          salary: 100000
        )
      end

      it "returns full salary" do
        get "/employees/#{fr_employee.id}/salary"

        json = JSON.parse(response.body)
        expect(json["gross_salary"]).to eq("100000.0")
        expect(json["deduction"]).to eq(0)
        expect(json["net_salary"]).to eq("100000.0")
      end
    end

    context "employee not found" do
      it "returns not found" do
        get "/employees/99999/salary"

        expect(response).to have_http_status(:not_found)
      end
    end
  end
end
