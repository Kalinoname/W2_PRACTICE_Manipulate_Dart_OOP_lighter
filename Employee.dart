enum Skills { Flutter, Dart, Other }

// Address---------------------------
class Address {
  final String _streat;
  final String _city;
  final String _zipcode;

  const Address(this._streat, this._city, this._zipcode);

  String get streat => _streat;
  String get city => _city;
  String get zipCode => _zipcode;

  String toString() {
    return '$_streat $_city $zipCode';
  }
}

// Employee---------------------------
class Employee {
  final String _name;
  final double _baseSalary;
  final List<Skills> _skills;
  final Address _address;
  final int _yearsOfExperience;

  Employee(
    this._name,
    this._baseSalary,
    this._skills,
    this._address,
    this._yearsOfExperience,
  );

  //MobileDeverlopment-----------------
  Employee.mobileDeverlopment(
    String name,
    Address address,
    int yearsOfExperience,
  ) : this(
        name,
        BASESALAY,
        [Skills.Flutter, Skills.Dart],
        address,
        yearsOfExperience,
      );

  // I use static because all employees can has the same salary.
  static const double BASESALAY = 40000;
  static const double EXPERIENCE_BONUS = 2000;
  static const double FLUTTER_BONUS = 5000;
  static const double DART_BONUS = 3000;
  static const double OTHER_BONUS = 1000;

  String get name => _name;
  double get baseSalary => _baseSalary;
  List<Skills> get skills => List.unmodifiable(_skills);
  Address get address => _address;
  int get yearsOfExperience => _yearsOfExperience;

  //Method compute
  double ComputeSalary() {
    double totalSalary = _baseSalary;
    totalSalary += _yearsOfExperience * EXPERIENCE_BONUS;

    for (Skills skills in _skills) {
      if (skills == Skills.Flutter) {
        totalSalary += FLUTTER_BONUS;
      } else if (skills == Skills.Dart) {
        totalSalary += DART_BONUS;
      } else if (skills == Skills.Other) {
        totalSalary += OTHER_BONUS;
      }
    }
    return totalSalary;
  }

  String toString() {
    return '''
          Name : $_name,
          Base Salary : $_baseSalary;
          Skills : $_skills;
          Address : $_address;
          Year of experince : $_yearsOfExperience;
          Total Salary : ${ComputeSalary()}
           ''';
  }
}

void main() {
  Address add1 = Address('100', 'Phnom Penh', '200');

  Employee emp1 = Employee('DarkTangent', 40000, [Skills.Flutter], add1, 2);

  Employee emp2 = Employee.mobileDeverlopment('DarkHydrus', add1, 10);

  print(emp1);
  print(emp2);
}
