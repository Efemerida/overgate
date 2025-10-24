import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:overgate/domain/models/history_event.dart';
import 'package:overgate/domain/models/user.dart';
import 'package:overgate/providers/history_provider.dart';
import 'package:overgate/providers/user_provider.dart';
import 'package:overgate/static/app_colors.dart';
import 'package:overgate/static/text_styles.dart';
import 'package:overgate/ui/components/error_component.dart';

class MainPage extends ConsumerStatefulWidget {
  const MainPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MainPageState();
}

class _MainPageState extends ConsumerState<MainPage> {
  // Состояние замочков для каждой адреса
  late List<bool> _locksOpen;

  @override
  void initState() {
    super.initState();
    _locksOpen = []; // инициализируется позже, когда будет User
  }

  Widget _getHeaderData(User user) {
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
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var userAsync = ref.watch(userProvider);
    var historyAsync = ref.watch(historyProvider);

    if (userAsync.isLoading || historyAsync.isLoading) {
      return CircularProgressIndicator();
    }
    if (userAsync.hasError || historyAsync.hasError) {
      ErrorComponent(message: 'Ошибка');
    }
    var user = userAsync.value!;
    var history = historyAsync.value!;
    // 🔹 Инициализация _locksOpen, если нужно
    if (_locksOpen.length != user.addresses.length) {
      _locksOpen = List.generate(user.addresses.length, (_) => false);
    }
    return _getContent(user, history);
  }

  Widget _getAddressData(User user) {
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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('Адреса', style: TextStyles.black_20_500)],
          ),
          SizedBox(height: 10),
          ...user.addresses.asMap().entries.map((entry) {
            int index = entry.key;
            var address = entry.value;
            return Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.indigoAccent, width: 1),
              ),
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 200,
                    child: Text(
                      address.address,
                      style: TextStyles.black_16_400,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _locksOpen[index] = true;
                      });
                      // через 2 секунды вернуть замок в закрытое состояние
                      Future.delayed(Duration(seconds: 2), () {
                        setState(() {
                          _locksOpen[index] = false;
                        });
                      });
                    },
                    child: Icon(
                      _locksOpen[index] ? Icons.lock_open : Icons.lock_outline,
                      color: Colors.indigoAccent,
                      size: 30,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _getContent(User user, List<HistoryEvent> history) {
    history.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text('Главная', style: TextStyles.black_36_600)],
              ),
              SizedBox(height: 10),
              _getHeaderData(user),
              SizedBox(height: 20),
              _getAddressData(user),
              SizedBox(height: 20),
              _getHistoryData(history),
            ],
          ),
        ),
      ),
    );
  }

  Widget _getHistoryData(List<HistoryEvent> history) {
    history = history.length > 5 ? history.sublist(0, 5) : history;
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
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: history.length + 1,
        itemBuilder: (context, index) => index == history.length
            ? ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.indigoAccent),
            onPressed: ()=>context.go('/history'), child: Text('Смотреть еще', style: TextStyles.white_15_400,))
            : index == 0
            ? Text('История', style: TextStyles.black_20_500)
            : Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.indigoAccent, width: 1),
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
                    Text(
                      DateFormat(
                        'yyyy.MM.dd MM:HH',
                      ).format(history[index].timestamp),
                      style: TextStyles.grey_12_400,
                    ),
                    Text(history[index].header, style: TextStyles.black_16_600),
                    SizedBox(height: 10),
                    Text(history[index].text, style: TextStyles.black_16_400),
                    SizedBox(height: 5),
                  ],
                ),
              ),
        separatorBuilder: (_, __) => SizedBox(height: 10),
      ),
    );
  }
}
