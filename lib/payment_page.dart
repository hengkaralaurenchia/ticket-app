import 'package:flutter/material.dart';
import 'package:ticket_app/components/popup_kredit.dart';
import 'package:ticket_app/components/popup_qris.dart';
import 'package:ticket_app/components/popup_tunai.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text("Pembayaran"),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 70,
                          width: 70,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.blue[50],
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.receipt_long_rounded,
                              color: Colors.blue,
                              size: 30,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Total Tagihan",
                              style: TextStyle(color: Colors.grey),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Rp. 450.000",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    const Row(
                      children: [
                        Text(
                          "Nama Pesanan",
                          style: TextStyle(color: Colors.grey),
                        ),
                        Spacer(),
                        Text(
                          "Tiket Dewasa - VIP",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Row(
                      children: [
                        Text(
                          "Tanggal",
                          style: TextStyle(color: Colors.grey),
                        ),
                        Spacer(),
                        Text(
                          "4 Desember 2025",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    "Pilih Metode Pembayaran",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              InkWell(
                onTap: () => PopupTunai.show(context),
                child: paymentItem(
                  icon: Icons.money,
                  iconColor: Colors.lightGreen,
                  title: "Tunai (Cash)",
                ),
              ),
              const SizedBox(height: 15),
              InkWell(
                onTap: () => PopupKredit.show(context),
                child: paymentItem(
                  icon: Icons.card_membership_outlined,
                  iconColor: Colors.deepPurpleAccent,
                  title: "Kartu Kredit",
                ),
              ),
              const SizedBox(height: 15),
              InkWell(
                onTap: () => PopupQris.show(context),
                child: paymentItem(
                  icon: Icons.qr_code,
                  iconColor: Colors.lightBlue,
                  title: "QRIS / QR PAY",
                ),
              ),
              const SizedBox(height: 25),
              Row(
                children: [
                  Text(
                    "Punya pertanyaan?",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    SizedBox(
                      height: 50,
                      width: 50,
                      child: Center(
                        child: Icon(Icons.help, color: Colors.blue, size: 30),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "Hubungi Admin untuk bantuan pertanyaan",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 150),
            ],
          ),
        ),
      ),
    );
  }

  Widget paymentItem({
    required IconData icon,
    required Color iconColor,
    required String title,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          SizedBox(
            height: 50,
            width: 50,
            child: Center(
              child: Icon(icon, color: iconColor, size: 30),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}
