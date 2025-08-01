base class Session {
  Session({required this.date, required this.customer, required this.amount});

  factory Session.test() => Session(date: DateTime.now(), customer: "test", amount: 100);

  final DateTime date;
  final String customer;
  final int amount;
}
