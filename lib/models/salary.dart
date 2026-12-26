class Salary {
  int? amount;
  bool isNegotiable;
  String display;

  Salary({
    this.amount,
    this.isNegotiable = true,
    this.display = 'حقوق توافقی',
  });

  factory Salary.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return Salary();
    }

    return Salary(
      amount: json['amount'] as int?,
      isNegotiable: (json['is_negotiable'] ?? true) as bool,
      display: (json['display'] ?? 'حقوق توافقی') as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'is_negotiable': isNegotiable,
      'display': display,
    };
  }
}
