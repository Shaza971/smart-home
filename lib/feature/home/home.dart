
import 'package:flutter/material.dart';
import 'package:mainproject/cores/utils/app_assets.dart';
import 'package:mainproject/cores/widgets/drewer.dart';


class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,

      appBar: AppBar(
        title: Text('My Home'),
        backgroundColor: Colors.grey,
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.person, color: Colors.green),
          ),
        ],
      ),

        drawer: drawer(),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Wednesday, June 20',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
                    ),
                    SizedBox(height: 4),

                    Text(
                      'Good evening, Rebecca',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 6),

                    Text('You have 3 rooms active and 12 devices running right now.'),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: infoCard(
                            icon: Icons.thermostat,
                            value: "22°C",
                            title: "Inside",
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: infoCard(
                            icon: Icons.wb_sunny_outlined,
                            value: "18°C",
                            title: "Outside",
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: infoCard(
                            icon: Icons.water_drop_outlined,
                            value: "58%",
                            title: "Humidity",
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
               const SizedBox(height: 20),
              roomCard(
                image: "livingRomeIamge",
                roomName: "living Room",
                details: "4 devices • 22°C",
              ),
              const SizedBox(height: 20),
              roomCard(
                image: "bedRomeIamge",
                roomName: "Bedroom",
                details: "3 devices • 20°C",
              ),
              const SizedBox(height: 15),
              roomCard(
                image: "kitchenRomeIamge",
                roomName: "Kitchen",
                details: "5 devices • 24°C",
              ),
              const SizedBox(height: 20),
              Text("Devices"),
              const SizedBox(height: 15),
              SizedBox(
                height: 250,
                child: GridView.count(
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.85,
                  children: [

                    deviceCard(
                      icon: Icons.lightbulb_outline,
                      title: "Main Light",
                      subTitle: "On • 72%",
                      cardColor: const Color(0xff28493E),
                      iconColor: Colors.white,
                      textColor: Colors.white,
                      switchValue: true,
                    ),

                    deviceCard(
                      icon: Icons.thermostat,
                      title: "Thermostat",
                      subTitle: "22°C • Auto",
                      cardColor: const Color(0xff28493E),
                      iconColor: Colors.white,
                      textColor: Colors.white,
                      switchValue: true,
                    ),

                    deviceCard(
                      icon: Icons.air,
                      title: "AC Unit",
                      subTitle: "Off",
                      cardColor: Colors.white,
                      iconColor: Colors.black,
                      textColor: Colors.black,
                      switchValue: false,
                    ),

                    deviceCard(
                      icon: Icons.lock_outline,
                      title: "Front Door",
                      subTitle: "Locked",
                      cardColor: const Color(0xff28493E),
                      iconColor: Colors.white,
                      textColor: Colors.white,
                      switchValue: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Color(0xFF2B473B),
        child: Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color(0xFF2B473B),
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home', backgroundColor: Colors.white),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "calendar"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_sharp), label: "calendar"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}

////////////////////////widget///////////////////////

Widget infoCard({
  required IconData icon,
  required String value,
  required String title,
}) {
  return Container(
    height: 110,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        Icon(
          icon,
          color: Colors.orange,
          size: 22,
        ),

        const SizedBox(height: 10),

        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          title,
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    ),
  );
}

Widget roomCard({
    required String image,
    required String roomName,
    required String details,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [

          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              image,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  roomName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  details,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios,
            color: Colors.grey,
            size: 18,
          ),
        ],
      ),
    );
  }

Widget deviceCard({
  required IconData icon,
  required String title,
  required String subTitle,
  required Color cardColor,
  required Color iconColor,
  required Color textColor,
  required bool switchValue,
}) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: cardColor,
      borderRadius: BorderRadius.circular(25),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white24,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(
            icon,
            color: iconColor,
          ),
        ),

        const Spacer(),

        Text(
          title,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          subTitle,
          style: TextStyle(
            color: textColor.withOpacity(.7),
            fontSize: 16,
          ),
        ),

        const Spacer(),

        Align(
          alignment: Alignment.bottomRight,
          child: Switch(
            value: switchValue,
            onChanged: (value) {},
          ),
        ),
      ],
    ),
  );
}

