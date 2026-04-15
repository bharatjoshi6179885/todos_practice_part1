import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todos_practice/app_widgets/my_outlined_custom_btn.dart';
import 'package:todos_practice/models/todo_model.dart';
import 'package:todos_practice/utils/utils_helper.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<TodoModel> listTodo = [
    TodoModel(
        title: "Notes App",
        desc: "Complete app with Firebase",
        assignedAt: DateTime.now().microsecondsSinceEpoch.toString())
  ];

  List<String> listPriority = ["Hight", "Medium", "Low"];

  var titleController = TextEditingController();

  var descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: RichText(text: TextSpan(
          text: "ToDo", style: mTextStyle16(),
          children: [
            TextSpan(text: "Manager", style: mTextStyle16(mFontWeight: FontWeight.bold, mColor: Colors.blue))
          ]
        ))
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),

        child: listTodo.isNotEmpty
            ? ListView.builder(
          itemCount: listTodo.length,
            itemBuilder: (_, index){
          return Card(
            elevation: 7,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)
            ),
            child: CheckboxListTile(
              controlAffinity: ListTileControlAffinity.leading,
              side: BorderSide(
                color: Colors.white,
                width: 2
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)
              ),
              tileColor: getBackgroundColor(listTodo[index].priority!),

              ///fillColor: MaterialStateProperty.resolveWith((states) => getBackgroundColor(listTodo[index].priority!)),
                value: listTodo[index].isCompleted,
                onChanged: (value){
                  listTodo[index].isCompleted = value;
                  setState(() {

                  });
                },
                title: Text(
                  listTodo[index].title!,
                  style: mTextStyle16( mColor: Colors.white).copyWith(
                      decoration: listTodo[index].isCompleted!
                      ? TextDecoration.lineThrough
                      : TextDecoration.none),
                ),
              subtitle: Text(
                listTodo[index].desc!,
                style: mTextStyle12(
                  mColor: Colors.white
                ).copyWith(
                    decoration: listTodo[index].isCompleted!
                        ? TextDecoration.lineThrough
                        : TextDecoration.none
                )
              ),
            ),
          );
        })
            : Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("No Todo's yet", style: mTextStyle16(mColor: Colors.grey.shade400),),
                SizedBox(
                  height: 2,
                ),
               MyOutlinedCustomBtn(title: "Add now +",
                   onPressed: (){
                 showModalBottomSheet(
                     context: context,
                     isScrollControlled: true,
                   builder: (_){
                       return bottomSheetContent(context);
                   }
                 );
               })
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
           showModalBottomSheet(
               context: context,
               builder: (_){
                 return bottomSheetContent(context);
               });

          },
        foregroundColor: Colors.blue,
        backgroundColor: Colors.white,
        splashColor: Colors.blue,
        elevation: 7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50)
        ),
      child: Icon(Icons.add),
      ),
    );
  }

  Color getBackgroundColor(int priority){
    if(priority==1){
      return Colors.blue;
    } else if (priority==2){
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  Widget bottomSheetContent(BuildContext context){
    return Container(
      padding: EdgeInsets.only(top: 11, left: 11, right: 11, bottom: 11+MediaQuery.of(context).viewInsets.bottom),
      width: double.infinity,
        height: MediaQuery.of(context).size.height*0.5
            + MediaQuery.of(context).viewInsets.bottom,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              InkWell(
                onTap: (){
                  Navigator.pop(context);
                },
                  child: Icon(Icons.arrow_back_ios_rounded,
                    color: Colors.blue,size: 16,)),
              SizedBox(width: 11,),
              Text('Add Todo', style: mTextStyle16(mColor: Colors.blue, mFontWeight: FontWeight.bold),),
            ],
          ),
          SizedBox(height: 21,),
          TextField(
            controller: titleController,
            style: mTextStyle16(),
            decoration: InputDecoration(
              hintText: "Enter title here..",
              label: Text('Title', style: mTextStyle16(mColor: Colors.blue),),
              hintStyle: mTextStyle16(mColor: Colors.grey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11),
                borderSide: BorderSide(
                  color: Colors.blue
                )
              )
            ),
          ),
          SizedBox(height: 11,),
          TextField(
            controller: descController,
            style: mTextStyle16(),
            decoration: InputDecoration(
                hintText: "Enter desc here..",
                label: Text('Desc', style: mTextStyle16(mColor: Colors.blue),),
                hintStyle: mTextStyle16(mColor: Colors.grey),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: BorderSide(
                        color: Colors.blue
                    )
                )
            ),
          ),
          SizedBox(height: 11,),
          DropdownMenu(
            width: MediaQuery.of(context).size.width-22,
              textStyle: mTextStyle16(),
              selectedTrailingIcon: Icon(Icons.low_priority_outlined),
              trailingIcon: Icon(Icons.arrow_drop_down_circle_rounded, color: Colors.blue,),
              label: Text("Priority", style: mTextStyle16(mColor: Colors.blue),),
              dropdownMenuEntries: listPriority.map(
                      (priority) => DropdownMenuEntry(
                          value: priority,
                          label: priority,
                        style: ButtonStyle(
                          textStyle: MaterialStateTextStyle.resolveWith((states) => mTextStyle12())
                        )
                      ))
                  .toList()
          ),
          SizedBox(height: 11,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
            MyOutlinedCustomBtn(
                title: "Add",
                onPressed: (){}
            ),
            MyOutlinedCustomBtn(
                title: "Cancel",
                onPressed: (){
                  Navigator.pop(context);
                }
            )
          ],)
        ],
      ),
    );
  }
}
