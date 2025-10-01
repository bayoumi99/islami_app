import 'package:flutter/material.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter = 0;
  String zekr = "سبحان الله";

  void increaseCounter() {
    setState(() {
      counter++;
      if (counter == 33) {
        counter = 0;
        if (zekr == "سبحان الله") {
          zekr = "الحمد لله";
        } else if (zekr == "الحمد لله") {
          zekr = "الله أكبر";
        } else {
          zekr = "سبحان الله";
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("سبحة", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: GestureDetector(
          onTap: increaseCounter,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى",
                  style: TextStyle(color: Colors.amber, fontSize: 20)),
              const SizedBox(height: 30),
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 220,
                    height: 220,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.amber, width: 5),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(zekr,
                          style: const TextStyle(
                              fontSize: 22, color: Colors.white)),
                      const SizedBox(height: 10),
                      Text("$counter",
                          style: const TextStyle(
                              fontSize: 30,
                              color: Colors.amber,
                              fontWeight: FontWeight.bold)),
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}


