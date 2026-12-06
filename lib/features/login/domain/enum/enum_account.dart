enum EnumAccount {
  accountId('account_id'),
  accountName('account_name'),
  accountEmail('account_email'),
  pinHash('pin_hash'),
  createdAt('created_at'),
  updatedAt('updated_at');

  final String value;
  const EnumAccount(this.value);
}
