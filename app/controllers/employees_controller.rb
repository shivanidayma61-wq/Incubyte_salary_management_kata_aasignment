class EmployeesController < ApplicationController
  before_action :set_employee, only: %i[show update destroy salary]

  def index
    employees = Employee.all
    render json: employees, status: :ok
  end

  def show
    render json: @employee, status: :ok
  end

  def create
    employee = Employee.new(employee_params)

    if employee.save
      render json: employee, status: :created
    else
      render json: { errors: employee.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @employee.update(employee_params)
      render json: @employee, status: :ok
    else
      render json: { errors: @employee.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    if @employee
      @employee.destroy
      head :no_content
    else
      render json: { error: "Employee not found" }, status: :not_found
    end
  end

  def salary
    result = SalaryCalculator.call(@employee)

    render json: {
      gross_salary: result.gross_salary,
      deduction: result.deduction,
      net_salary: result.net_salary
    }, status: :ok
  end

  private

  def set_employee
    @employee = Employee.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Employee not found" }, status: :not_found
  end

  def employee_params
    params.require(:employee)
          .permit(:full_name, :job_title, :country, :salary)
  end
end
