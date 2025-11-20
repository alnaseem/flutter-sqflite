import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naseem/main/main_Layout/component/goal_item.dart';
import 'package:naseem/main/main_Layout/cubit/main_cubit.dart';
import 'package:naseem/main/main_Layout/cubit/main_states.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MainCubit()
        ..initSql()
        ..getData(),
      child: BlocConsumer<MainCubit, MainStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: Center(
                child: Text(
                  "GOALS",
                  style: TextStyle(
                      letterSpacing: 4,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 37),
                ),
              ),
              backgroundColor: Colors.blue[700],
            ),
            body: ListView.builder(
                itemCount: MainCubit.get(context).list.length,
                itemBuilder: (context, index) => goalItem(
                      context,
                      MainCubit.get(context).list[index]['id'],
                      MainCubit.get(context).list[index]['name'],
                    )),
            floatingActionButton: FloatingActionButton(
              backgroundColor: Colors.blue[900],
              onPressed: () {
                MainCubit.get(context).addTextControler.text = '';
                showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)),
                          content: Container(
                            height: 140,
                            child: Column(
                              children: [
                                Container(
                                  color: Colors.blue[900],
                                  height: 35,
                                  child: Center(
                                    child: Text(
                                      'Write your Goals: ',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 8),
                                TextField(
                                  controller:
                                      MainCubit.get(context).addTextControler,
                                  decoration: InputDecoration(
                                      filled: true,
                                      //fillColor: Colors.white,
                                      label: Text("Write Here"),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                      contentPadding: EdgeInsets.all(5)),
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: ElevatedButton(
                                          style: ButtonStyle(
                                              backgroundColor:
                                                  WidgetStatePropertyAll(
                                                      Colors.red)),
                                          onPressed: () {
                                            MainCubit.get(context).isertData(
                                                MainCubit.get(context)
                                                    .addTextControler
                                                    .text
                                                    .toString());
                                            MainCubit.get(context)
                                                .addTextControler
                                                .text = '';
                                            MainCubit.get(context).getData();
                                            Navigator.pop(context);
                                          },
                                          child: Text(
                                            'Add',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold),
                                          )),
                                    ),
                                    SizedBox(width: 5),
                                    Expanded(
                                      child: ElevatedButton(
                                          style: ButtonStyle(
                                            backgroundColor:
                                                WidgetStateProperty.all(
                                                    Colors.blue),
                                          ),
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child: Text(
                                            'Cancel',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold),
                                          )),
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),
                        ));
              },
              child: Icon(
                Icons.add,
                size: 33,
                color: Colors.white,
              ),
            ),
          );
        },
      ),
    );
  }
}
