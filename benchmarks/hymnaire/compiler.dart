import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:vector_graphics_compiler/vector_graphics_compiler.dart' as vg;

void main(List<String> args) {
 final folder=args[0], run=int.parse(args[1]);
 final stage=args.length>2?Directory(args[2]):null; stage?.createSync(recursive:true);
 final files=Directory('$folder/scores').listSync().whereType<File>().where((f)=>f.path.endsWith('.svg')).toList()..sort((a,b)=>a.path.compareTo(b.path));
 files.shuffle(Random(732+run));
 // In-process compilation only; flags identical to flutter_svg loader.
 final seed=files.first.readAsStringSync();
 vg.encodeSvg(debugName:'benchmark',xml:seed,enableClippingOptimizer:false,enableMaskingOptimizer:false,enableOverdrawOptimizer:false);
 final baseline=ProcessInfo.currentRss; var high=baseline;
 final result=<String,dynamic>{};
 for (final file in files){
  final xml=file.readAsStringSync(); final sw=Stopwatch()..start();
  final bytes=vg.encodeSvg(debugName:'benchmark',xml:xml,enableClippingOptimizer:false,enableMaskingOptimizer:false,enableOverdrawOptimizer:false);
  final ms=sw.elapsedMicroseconds/1000; high=max(high,ProcessInfo.currentRss);
  result[file.uri.pathSegments.last]={'ms':ms,'binary_bytes':bytes.length};
  if(stage!=null) File('${stage.path}/${file.uri.pathSegments.last}.vec').writeAsBytesSync(bytes);
 }
 print(jsonEncode({'folder':folder,'run':run,'rss_baseline':baseline,'rss_sampled_high':high,'rss_process_max':ProcessInfo.maxRss,'files':result}));
}
