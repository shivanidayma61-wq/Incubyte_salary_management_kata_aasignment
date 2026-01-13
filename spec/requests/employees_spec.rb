require 'rails_helper'

RSpec.describe "Employees API", type: :request do
  let!(:employee) do
    Employee.create!(
      full_name: "John Doe",
      job_title: "Software Engineer",
      country: "India",
      salary: 100_000
    )
  end

  let(:valid_params) do
    {
      employee: {
        full_name: "Jane Smith",
        job_title: "Manager",
        country: "United States",
        salary: 150_000
      }
    }
  end

  let(:invalid_params) do
    {
      employee: {
        full_name: nil,
        job_title: nil,
        country: nil,
        salary: nil
      }
    }
  end

  # ---------------- INDEX ----------------
  describe "GET /employees" do
    it "returns all employees" do
      get "/employees"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json.length).to eq(1)
    end

    context "when there are no employees" do
      it "returns an empty list" do
        Employee.delete_all

        get "/employees"

        expect(response).to have_http_status(:ok)
        json = JSON.parse(response.body)
        expect(json).to be_an(Array)
        expect(json.length).to eq(0)
      end
    end
  end

  # ---------------- SHOW ----------------
  describe "GET /employees/:id" do
    context "when employee exists" do
      it "returns the employee" do
        get "/employees/#{employee.id}"

        expect(response).to have_http_status(:ok)
        json = JSON.parse(response.body)
        expect(json["full_name"]).to eq("John Doe")
      end
    end

    context "when employee does not exist" do
      it "returns not found" do
        get "/employees/99999"

        expect(response).to have_http_status(:not_found)
        json = JSON.parse(response.body)
        expect(json["error"]).to eq("Employee not found")
      end
    end
  end

  # ---------------- CREATE ----------------
  describe "POST /employees" do
    context "with valid params" do
      it "creates an employee" do
        expect {
          post "/employees", params: valid_params
        }.to change(Employee, :count).by(1)

        expect(response).to have_http_status(:created)
      end
    end

    context "with invalid params" do
      it "does not create employee" do
        post "/employees", params: invalid_params

        expect(response).to have_http_status(:unprocessable_entity)
        json = JSON.parse(response.body)
        expect(json["errors"]).to include("Full name can't be blank")
      end
    end
  end

  # ---------------- UPDATE ----------------
  describe "PUT /employees/:id" do
    context "with valid params" do
      it "updates employee" do
        put "/employees/#{employee.id}", params: {
          employee: { job_title: "Tech Lead" }
        }

        expect(response).to have_http_status(:ok)
        expect(employee.reload.job_title).to eq("Tech Lead")
      end
    end

    context "with invalid params" do
      it "returns validation errors" do
        put "/employees/#{employee.id}", params: invalid_params

        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  # ---------------- DESTROY ----------------
  describe "DELETE /employees/:id" do
    it "deletes employee" do
      expect {
        delete "/employees/#{employee.id}"
      }.to change(Employee, :count).by(-1)

      expect(response).to have_http_status(:no_content)
    end

    context "when employee does not exist" do
      it "returns not found and does not change count" do
        Employee.delete_all

        expect {
          delete "/employees/999999"
        }.not_to change(Employee, :count)

        expect(response).to have_http_status(:not_found)
        json = JSON.parse(response.body)
        expect(json["error"]).to eq("Employee not found")
      end
    end
  end

 
end
