enum EnumModelTransaction {
  id('id'),
  title('title'),
  categoryName('category_name'),
  categoryId('category_id'),
  amount('amount'),
  type('type'),
  iconId('icon_id'),
  colorHex('color_hex'),
  date('date');

  final String value;
  const EnumModelTransaction(this.value);
}
