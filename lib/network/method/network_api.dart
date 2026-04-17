import 'package:proj_w_rana/network/method/emailed_api.dart';
import 'package:proj_w_rana/network/method/shared_api.dart';
import 'package:proj_w_rana/network/method/viewed_api.dart';

class NetworkApi {
  final EmailedApi emailed = EmailedApi();
  final SharedApi shared = SharedApi();
  final ViewedApi viewedApi = ViewedApi();
}