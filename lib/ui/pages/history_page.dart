import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:intl/intl.dart';
import 'package:overgate/domain/models/history_event.dart';
import 'package:overgate/domain/models/user.dart';
import 'package:overgate/providers/history_provider.dart';
import 'package:overgate/providers/user_provider.dart';
import 'package:overgate/static/app_colors.dart';
import 'package:overgate/static/text_styles.dart';
import 'package:overgate/ui/components/error_component.dart';

class HistoryPage extends ConsumerStatefulWidget {
  const HistoryPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HistoryPageState();
}

class _HistoryPageState extends ConsumerState<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    var historyAsync = ref.watch(historyProvider);

    return historyAsync.when(
      data: (history) => _getContent(history),
      error: (err, _) => ErrorComponent(message: err.toString()),
      loading: () => CircularProgressIndicator(),
    );
  }

  Widget _getContent(List<HistoryEvent> history) {
    history.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      height: 300,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('История', style: TextStyles.black_36_600),
              ],
            ),
            SizedBox(height: 10),
            _getHistoryData(history),
          ],
        ),
      ),
    );
  }

  Widget _getHistoryData(List<HistoryEvent> history) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.8,
      child: ListView.separated(
        itemCount: history.length,
        itemBuilder: (context, index) => Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: Offset(0, 5),
            )]
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('yyyy.MM.dd MM:HH').format(history[index].timestamp),
                style: TextStyles.grey_12_400,
              ),
              Text(history[index].header, style: TextStyles.black_16_600),
              SizedBox(height: 10,),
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
