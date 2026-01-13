class SalaryCalculator
  Result = Struct.new(:gross_salary, :deduction, :net_salary)

  def self.call(employee)
    gross = employee.salary
    deduction = calculate_deduction(employee.country, gross)

    Result.new(
      gross,
      deduction,
      gross - deduction
    )
  end

  def self.calculate_deduction(country, gross)
    case country
    when "India"
      gross * 0.10
    when "United States"
      gross * 0.12
    else
      0
    end
  end

  private_class_method :calculate_deduction
end
