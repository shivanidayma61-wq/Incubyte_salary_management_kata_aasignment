class MetricsController < ApplicationController
  def country
    employees = Employee.where(country: params[:country])

    if employees.empty?
      return render json: { error: "No employees found for country" }, status: :not_found
    end

    render json: {
      country: params[:country],
      min_salary: employees.minimum(:salary),
      max_salary: employees.maximum(:salary),
      average_salary: employees.average(:salary).to_f.round(2)
    }, status: :ok
  end

  def job_title
    employees = Employee.where(job_title: params[:job_title])

    if employees.empty?
      return render json: { error: "No employees found for job title" }, status: :not_found
    end

    render json: {
      job_title: params[:job_title],
      average_salary: employees.average(:salary).to_f.round(2)
    }, status: :ok
  end
end
