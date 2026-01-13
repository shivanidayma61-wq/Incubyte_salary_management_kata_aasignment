require 'rails_helper'

RSpec.describe "Salary Metrics API", type: :request do
  describe "GET /metrics/country/:country" do
    context "when employees exist for country" do
      before do
        Employee.create!(
          full_name: "A",
          job_title: "Dev",
          country: "India",
          salary: 100
        )
        Employee.create!(
          full_name: "B",
          job_title: "QA",
          country: "India",
          salary: 300
        )
      end

      it "returns min, max and average salary" do
        get "/metrics/country/India"

        expect(response).to have_http_status(:ok)
        json = JSON.parse(response.body)

        expect(json["min_salary"]).to eq("100.0")
        expect(json["max_salary"]).to eq("300.0")
        expect(json["average_salary"]).to eq(200.0)
      end
    end

    context "when only one employee exists" do
      before do
        Employee.create!(
          full_name: "Solo",
          job_title: "Dev",
          country: "France",
          salary: 500
        )
      end

      it "returns same min, max and average" do
        get "/metrics/country/France"

        json = JSON.parse(response.body)
        expect(json["min_salary"]).to eq("500.0")
        expect(json["max_salary"]).to eq("500.0")
        expect(json["average_salary"]).to eq(500.0)
      end
    end

    context "when no employees exist" do
      it "returns not found" do
        get "/metrics/country/Germany"

        expect(response).to have_http_status(:not_found)
        json = JSON.parse(response.body)
        expect(json["error"]).to eq("No employees found for country")
      end
    end
  end
end
