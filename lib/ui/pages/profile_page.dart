import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:overgate/domain/models/car.dart';
import 'package:overgate/domain/models/user.dart';
import 'package:overgate/providers/user_provider.dart';
import 'package:overgate/static/app_colors.dart';
import 'package:overgate/static/text_styles.dart';
import 'package:overgate/ui/components/error_component.dart';
import 'package:permission_handler/permission_handler.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    var user = ref.watch(userProvider);

    return user.when(
      data: (user) => _getContent(user),
      error: (err, _) => ErrorComponent(message: err.toString()),
      loading: () => CircularProgressIndicator(),
    );
  }

  Widget _getProfileData(User user) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                child: Icon(Icons.emoji_emotions, size: 80),
                backgroundColor: Colors.white,
                radius: 40,
              ),
              SizedBox(width: 10),
              Column(
                children: [
                  Text(
                    "${user.surname}\n${user.name}\n${user.patronimic}",
                    style: TextStyles.black_20_500,
                  ),
                ],
              ),
            ],
          ),
          user.email != null ? SizedBox(height: 10) : SizedBox.shrink(),
          user.email != null
              ? Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text(user.email!, style: TextStyles.black_16_400),
                )
              : SizedBox.shrink(),
          user.numberOfPhone != null ? SizedBox(height: 10) : SizedBox.shrink(),
          user.numberOfPhone != null
              ? Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    user.numberOfPhone,
                    style: TextStyles.black_16_400,
                  ),
                )
              : SizedBox.shrink(),
        ],
      ),
    );
  }

  Widget _getContent(User user) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text('Профиль', style: TextStyles.black_36_600),
          Icon(Icons.edit)]),
          SizedBox(height: 10),
          _getProfileData(user),
          SizedBox(height: 30),
          _getCarsData(user),
          SizedBox(height: 30),
          _getAddressData(user),
          SizedBox(height: 30),

        ],
      ),
    ));
  }

  Widget _getAddressData(User user) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Адреса', style: TextStyles.black_20_500),
            ],
          ),

          SizedBox(height: 10),
          ...user.addresses.map((address) =>
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.indigoAccent, width: 1)
            ),
            padding: EdgeInsets.all(10),
            child: Text(address.address, style: TextStyles.black_16_400),
          )),
        ],
      ),
    );
  }


  Widget _getCarsData(User user) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      height: 300,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Машины', style: TextStyles.black_20_500),
              InkWell(
                  onTap: () => showAddCarBottomSheet(),
                  child: Icon(Icons.add))
            ],
          ),
          
          SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: user.cars.length,
              itemBuilder: (context, index) => Container(
padding: EdgeInsets.only(right: 20),
                width: MediaQuery.of(context).size.width*0.83,
                child: SingleChildScrollView(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(user.cars[index].name, style: TextStyles.black_16_400,),
                      Text(user.cars[index].status, style: TextStyles.black_16_400),
                    ],
                  ),
                  SizedBox(height: 5),
                  Image(image: user.cars[index].car!),
                  SizedBox(height: 5),
                  Image(image: user.cars[index].number!),
                  SizedBox(height: 5),
                ],
              )),
            )),
          ),
        ],
      ),
    );
  }


  void showAddCarBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final nameController = TextEditingController();
        final statusController = TextEditingController();
        File? carPhotoFile;
        File? numberPhotoFile;
        final picker = ImagePicker();

        Future<void> _pickImage(bool isCarPhoto, void Function(void Function()) setState) async {
          final status = await Permission.photos.request();
          if (!status.isGranted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Разрешение на доступ к галерее не предоставлено')),
            );
            return;
          }

          final XFile? image = await picker.pickImage(source: ImageSource.gallery);
          if (image != null) {
            setState(() {
              if (isCarPhoto) {
                carPhotoFile = File(image.path);
              } else {
                numberPhotoFile = File(image.path);
              }
            });
          }
        }

        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6,
          maxChildSize: 0.9,
          minChildSize: 0.4,
          builder: (context, scrollController) {
            return StatefulBuilder(
              builder: (context, setState) {
                return SingleChildScrollView(
                  controller: scrollController,
                  padding: EdgeInsets.only(
                    left: 20,
                    right: 20,
                    bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                    top: 10,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey[400],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text('Добавить машину', style: TextStyles.black_20_500),
                      const SizedBox(height: 20),
                      TextField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          labelText: 'Название машины',
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.indigoAccent, width: 1),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: carPhotoFile != null ? Colors.indigo : Colors.indigoAccent,
                            ),
                            onPressed: () => _pickImage(true, setState),
                            icon: const Icon(Icons.directions_car, color: Colors.white),
                            label: const Text('Фото машины', style: TextStyles.white_12_400),
                          ),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: numberPhotoFile != null ? Colors.indigo : Colors.indigoAccent,
                            ),
                            onPressed: () => _pickImage(false, setState),
                            icon: const Icon(Icons.numbers, color: Colors.white),
                            label: const Text('Фото номера', style: TextStyles.white_12_400),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      if (carPhotoFile != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.file(carPhotoFile!, height: 120, fit: BoxFit.cover),
                          ),
                        ),
                      if (numberPhotoFile != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.file(numberPhotoFile!, height: 120, fit: BoxFit.cover),
                          ),
                        ),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            // Проверка всех полей
                            if (nameController.text.isEmpty ||
                                statusController.text.isEmpty ||
                                carPhotoFile == null ||
                                numberPhotoFile == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Заполните все поля и добавьте фото')),
                              );
                              return;
                            }

                            // Создаем объект Car
                            final newCar = Car(
                              id: DateTime.now().millisecondsSinceEpoch,
                              name: nameController.text,
                              status: statusController.text,
                              car: FileImage(carPhotoFile!),
                              number: FileImage(numberPhotoFile!),
                            );

                            // Вызов метода провайдера для сохранения
                            //ref.read(carsProvider.notifier).addCar(newCar);

                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigoAccent,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text('Сохранить', style: TextStyles.white_15_400),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

}
