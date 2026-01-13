require 'rails_helper'

RSpec.describe Employee, type: :model do
  it "is valid with valid attributes" do
    employee = Employee.new(
      full_name: "Shivani Dayma",
      job_title: "Software Engineer",
      country: "India",
      salary: 100000
    )

    expect(employee).to be_valid
  end

  it "is invalid without full_name" do
    employee = Employee.new(full_name: nil)
    expect(employee).not_to be_valid
  end
end
