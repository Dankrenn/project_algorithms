import 'dart:math';
import 'package:flutter/material.dart';
import 'data_column_widget.dart';

class MyPage extends StatefulWidget {
  const MyPage({super.key});

  @override
  State<MyPage> createState() => _MyPageState();
}

class _MyPageState extends State<MyPage> {
  List<int> array = [31, 47, 34, 75, 110, 43, 21, 11, 9];
  final TextEditingController controller = TextEditingController();
  int? foundIndex;

  void sort(List<int> array) {
    setState(() {
      for (int j = 0; j < array.length - 1; j++) {
        for (int i = 0; i < array.length - 1 - j; i++) {
          if (array[i] < array[i + 1]) {
            int temp = array[i];
            array[i] = array[i + 1];
            array[i + 1] = temp;
          }
        }
      }
    });
  }

  void randomData(List<int> array) {
    setState(() {
      var rand = Random();
      for (int i = 0; i < array.length; i++) {
        this.array[i] = rand.nextInt(101);
      }
      controller.clear();
      foundIndex = null;
    });
  }

  void binarySearch(List<int> array) {
    setState(() {
      try {
        int searchValue = int.parse(controller.text);
        foundIndex = null;

        int left = 0;
        int right = array.length - 1;

        while (left <= right) {
          int mid = ((left + right) / 2).round();

          if (array[mid] == searchValue) {
            foundIndex = mid;
            break;
          } else if (array[mid] > searchValue) {
            left = mid + 1;
          } else {
            right = mid - 1;
          }
        }

        if (foundIndex == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Элемент $searchValue не найден в массиве'),
              duration: Duration(seconds: 2),
            ),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Введите корректное число'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Алгоритмы'), centerTitle: true),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: 'Введите значение для бинарного поиска',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 200,
                      child: ListView.builder(
                        itemCount: array.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: EdgeInsets.all(10),
                            child: DataColumnWidget(
                              number: array[index],
                              isNumberSearch: foundIndex == index,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  sort(array);
                },
                child: Text('Отсортировать массив'),
              ),
              SizedBox(height: 15),

              ElevatedButton(
                onPressed: () {
                  randomData(array);
                },
                child: Text('Заполнить данными массив'),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  binarySearch(array);
                },
                child: Text('Совершить бинарный поиск'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
