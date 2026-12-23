import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:crypto/crypto.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';

Future<ui.Image> raster(PictureInfo p,int width) async {
 final double scale=width/p.size.width;
 final recorder=ui.PictureRecorder();
 final canvas=ui.Canvas(recorder)..scale(scale);
 canvas.drawPicture(p.picture);
 final pic=recorder.endRecording();
 final image=await pic.toImage(width,max(1,(p.size.height*scale).round()));
 pic.dispose();
 return image;
}
void main(){
 TestWidgetsFlutterBinding.ensureInitialized();
 test('flutter_svg actual loader, picture and raster timings', () async {
  const folder=String.fromEnvironment('CORPUS');
  const run=int.fromEnvironment('RUN');
  const width=int.fromEnvironment('WIDTH',defaultValue:393);
  final files=Directory('../$folder/scores').listSync().whereType<File>().where((f)=>f.path.endsWith('.svg')).toList()..sort((a,b)=>a.path.compareTo(b.path));
  files.shuffle(Random(732+run));
  final payload=<String,dynamic>{};
  final baseline=ProcessInfo.currentRss; var high=baseline;
  for(final file in files){
   final name=file.uri.pathSegments.last;
   final value=file.readAsStringSync();
   svg.cache.clear();
   final loader=SvgStringLoader(value);
   final watch=Stopwatch()..start();
   final bytes=await loader.loadBytes(null);
   final cold=watch.elapsedMicroseconds/1000; watch.reset();
   await loader.loadBytes(null);
   final warm=watch.elapsedMicroseconds/1000; watch.reset();
   final picture=await vg.loadPicture(loader,null);
   final decode=watch.elapsedMicroseconds/1000; watch.reset();
   final im=await raster(picture,width);
   final rasterMs=watch.elapsedMicroseconds/1000;
   final pixels=await im.toByteData(format:ui.ImageByteFormat.rawRgba);
   final digest=sha256.convert(pixels!.buffer.asUint8List()).toString();
   watch.reset();
   final im2=await raster(picture,width);
   final warmRasterMs=watch.elapsedMicroseconds/1000;
   final pixels2=await im2.toByteData(format:ui.ImageByteFormat.rawRgba);
   expect(sha256.convert(pixels2!.buffer.asUint8List()).toString(),digest,reason:name);
   im2.dispose();
   high=max(high,ProcessInfo.currentRss);
   payload[name]={'cold_compile_ms':cold,'cached_compile_ms':warm,'picture_decode_ms':decode,'raster_ms':rasterMs,'warm_raster_ms':warmRasterMs,'binary_bytes':bytes.lengthInBytes,'width':im.width,'height':im.height,'sha256':digest};
   im.dispose(); picture.picture.dispose();
  }
  final result={'folder':folder,'run':run,'width':width,'rss_baseline':baseline,'rss_sampled_high':high,'rss_process_max':ProcessInfo.maxRss,'files':payload};
  File('../flutter-$folder-$width-$run.json').writeAsStringSync(jsonEncode(result));
 },timeout:const Timeout(Duration(minutes:15)));
}
