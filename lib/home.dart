
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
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

        drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: Text('Item 1'),
              onTap: () {},
            ),
            ListTile(
              title: Text('Item 2'),
              onTap: () {},
            ),
          ],
        ),
      ),

      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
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

            // الـ List view الأفقية وفيها الـ 3 كروت متكررين عشان يملوا الشاشة
            SizedBox(
              width: double.infinity,
              height: 120,
              child: ListView.separated(
                itemBuilder: (context, index) => Container(
                  margin: EdgeInsets.all(20),
                  child: Text('$index'),

                ),
                
                itemCount: 50,
                separatorBuilder: (context, index) => Divider(),
                scrollDirection: Axis.horizontal,

              ),
            ),
            SizedBox(height: 24),
            Row(
              children: [
                Text(
                  'Rooms',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    'See all',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ),
              ],
            ),

        Expanded(
          child: ListView(
            children: [
              Container(
                margin: EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/images/Living_Room.png',
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(
                    'Living Room',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '4 devices · 22°C',
                    style: TextStyle(color: Colors.grey),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.grey,
                  ),
                ),
              ),

            Container(
              margin: EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'assets/images/Bedroom.png',
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(
                  'Bedroom',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '3 devices · 20°C',
                  style: TextStyle(color: Colors.grey),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey,
                ),
              ),
            ),
              Container(
                margin: EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/images/Kitchen.png',
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(
                    'Kitchen  ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '3 devices · 20°C',
                    style: TextStyle(color: Colors.grey),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.grey,
                  ),
                ),
              ),


            ]
          ),
        ),
            Container(
              child: Text('Devices',style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),

            ),
      ],
          
       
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
          BottomNavigationBarItem(icon: Icon(Icons.home,), label: 'home' ,backgroundColor: Colors.white,),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart ), label: "calendar"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_sharp ), label: "calendar"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),

        ],
      ),
    );
  }
}