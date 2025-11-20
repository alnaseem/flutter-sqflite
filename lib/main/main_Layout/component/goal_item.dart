import 'package:flutter/material.dart';
import 'package:naseem/main/main_Layout/cubit/main_cubit.dart';

Widget goalItem(context, id, goalName) => InkWell(
      onTap: () {
        MainCubit.get(context).addTextControler.text = goalName;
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
                              'Editing: ',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        TextField(
                          controller: MainCubit.get(context).addTextControler,
                          decoration: InputDecoration(
                              filled: true,

                              //fillColor: Colors.white,
                              label: Text(goalName),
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
                                          WidgetStatePropertyAll(Colors.red)),
                                  onPressed: () {
                                    // MainCubit.get(context).addTextControler.text =
                                    //     '';
                                    MainCubit.get(context).removeData(id);
                                    MainCubit.get(context).getData();
                                    Navigator.pop(context);
                                  },
                                  child: Text(
                                    'حذف',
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
                                        WidgetStateProperty.all(Colors.blue),
                                  ),
                                  onPressed: () {
                                    MainCubit.get(context).updateData(
                                        id,
                                        MainCubit.get(context)
                                            .addTextControler
                                            .text
                                            .toString());
                                    MainCubit.get(context).getData();
                                    Navigator.pop(context);
                                  },
                                  child: Text(
                                    'تعديل',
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
      child: Container(
        height: 80,
        margin: EdgeInsets.all(8),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            boxShadow: [
              BoxShadow(
                  color: Colors.deepPurple, blurRadius: 5, offset: Offset(2, 2))
            ],
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.blue[900]!],
              begin: Alignment.bottomRight,
            )),
        child: Center(
          child: Text(
            "$id  : $goalName",
            style: TextStyle(
                fontSize: 17, color: Colors.white, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
