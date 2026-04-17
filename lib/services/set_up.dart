
import 'package:get_it/get_it.dart';
import 'package:proj_w_rana/layar/articles_layers.dart';
import 'package:proj_w_rana/network/method/network_api.dart';

void setup() {
  GetIt.instance.registerSingleton<NetworkApi>(NetworkApi());
  GetIt.instance.registerSingleton<ArticlesLayers>(ArticlesLayers());

}