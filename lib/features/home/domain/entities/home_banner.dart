import 'package:equatable/equatable.dart';

class HomeBanner extends Equatable {
  final String bannerId;
  final String title;
  final String imageUrl;
  final String? actionUrl;

  const HomeBanner({
    required this.bannerId,
    required this.title,
    required this.imageUrl,
    this.actionUrl,
  });

  @override
  List<Object?> get props => [bannerId, title, imageUrl, actionUrl];
}
