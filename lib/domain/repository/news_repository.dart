import 'package:football/domain/domain.dart';
import 'package:football/model/news.dart';

abstract mixin class NewsRepository {
  Future<Either<Failure, List<int>>> fetchNews();

  Stream<News> watchNews();
}