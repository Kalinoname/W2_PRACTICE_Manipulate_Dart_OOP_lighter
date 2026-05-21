class BankAccount {
  final int accoutID;
  final String accountOwner;
  double _balance;

  BankAccount(this.accoutID, this.accountOwner, [this._balance = 0.0]);

  // return balance
  double balance() {
    return _balance;
  }

  // Withdraw
  void Withdraw(double amount) {
    if (amount <= 0) {
      throw Exception('Withdraw money can not be negative.');
    }
    if (_balance - amount < 0) {
      throw Exception(
        'Your amount that want to withdraw is more then balance.',
      );
    }
    _balance -= amount;
  }

  // Credit
  void Credit(double amount) {
    if (amount < 0) {
      throw Exception('Amount can not be negative.');
    }
    _balance += amount;
  }

  String toString() {
    return 'BankAccount:(Id : $accoutID, Owner : $accountOwner, Balance : $_balance)';
  }
}

class Bank {
  final String name;
  final List<BankAccount> _account = [];

  Bank(this.name);

  //In requirement no need but i just want use unmodifiable for make sure it can't be change can read only
  List<BankAccount> get accounts => List.unmodifiable(_account);

  //Account is need to uniqe id
  BankAccount CreateAccount(int accoutID, String accountOwner) {
    // chech exite accout id
    bool exite = _account.any((acc) => acc.accoutID == accoutID);
    if (exite) {
      throw Exception('Account ID $accoutID is already exited.');
    }

    final newAccount = BankAccount(accoutID, accountOwner);
    _account.add(newAccount);
    return newAccount;
  }
}

void main() {
  Bank bank = Bank('ABA');
  BankAccount acc1 = bank.CreateAccount(1, 'Tanget');

  print('------------Credit------------');
  acc1.Credit(100);
  print('Blance credit : ${acc1._balance}');

  print('------------Withdraw------------');
  acc1.Withdraw(30);
  print('Balance after withdraw : ${acc1._balance}');

  print('Current Balance : ${acc1._balance}');
  print(acc1);
}
