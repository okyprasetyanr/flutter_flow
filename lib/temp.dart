import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: FormPage()),
  );
}

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  String? category;
  String? wallet;
  DateTime date = DateTime(2026, 11, 26);

  // Format tanggal tanpa package tambahan
  String formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  // Field untuk kategori dan wallet
  Widget choiceField({
    required String label,
    required String hint,
    required IconData icon,
    required Color iconColor,
    required Color iconBackground,
    required String? value,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 10),

        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            height: 66,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: iconBackground,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: iconColor, size: 21),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Text(
                    value ?? hint,
                    style: TextStyle(
                      fontSize: 16,
                      color: value == null
                          ? const Color(0xFF858B91)
                          : const Color(0xFF252B32),
                    ),
                  ),
                ),

                const Icon(
                  Icons.chevron_right,
                  size: 26,
                  color: Color(0xFF252B32),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Field untuk tanggal
  Widget dateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tanggal',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 10),

        InkWell(
          onTap: () async {
            final selected = await showDatePicker(
              context: context,
              initialDate: date,
              firstDate: DateTime(2020),
              lastDate: DateTime(2100),
            );

            if (selected != null) {
              setState(() {
                date = selected;
              });
            }
          },
          borderRadius: BorderRadius.circular(14),
          child: Container(
            height: 62,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_month_outlined,
                  size: 24,
                  color: Color(0xFF252B32),
                ),
                const SizedBox(width: 14),
                Text(
                  formatDate(date),
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF252B32),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              choiceField(
                label: 'Kategori',
                hint: 'Pilih kategori',
                icon: Icons.restaurant,
                iconColor: const Color(0xFFF28C28),
                iconBackground: const Color(0xFFFFEAD5),
                value: category,
                onTap: () async {
                  final result = await showModalBottomSheet<String>(
                    context: context,
                    builder: (context) => Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          title: const Text('Makanan'),
                          onTap: () => Navigator.pop(context, 'Makanan'),
                        ),
                        ListTile(
                          title: const Text('Transportasi'),
                          onTap: () => Navigator.pop(context, 'Transportasi'),
                        ),
                        ListTile(
                          title: const Text('Belanja'),
                          onTap: () => Navigator.pop(context, 'Belanja'),
                        ),
                      ],
                    ),
                  );

                  if (result != null) {
                    setState(() => category = result);
                  }
                },
              ),

              const SizedBox(height: 28),

              choiceField(
                label: 'Wallet',
                hint: 'Pilih wallet',
                icon: Icons.account_balance_wallet,
                iconColor: const Color(0xFF2475D0),
                iconBackground: const Color(0xFFDDF5EB),
                value: wallet,
                onTap: () async {
                  final result = await showModalBottomSheet<String>(
                    context: context,
                    builder: (context) => Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          title: const Text('Cash'),
                          onTap: () => Navigator.pop(context, 'Cash'),
                        ),
                        ListTile(
                          title: const Text('Bank'),
                          onTap: () => Navigator.pop(context, 'Bank'),
                        ),
                        ListTile(
                          title: const Text('E-Wallet'),
                          onTap: () => Navigator.pop(context, 'E-Wallet'),
                        ),
                      ],
                    ),
                  );

                  if (result != null) {
                    setState(() => wallet = result);
                  }
                },
              ),

              const SizedBox(height: 28),

              dateField(),
            ],
          ),
        ),
      ),
    );
  }
}
