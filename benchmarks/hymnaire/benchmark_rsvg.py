#!/usr/bin/env python3
"""Independent SVG parsing and rendering benchmark via actual librsvg/Cairo.
Not Flutter or iOS; compare pixels and CPU wall durations reproducibly.
Run from directory containing original/scores and compact/scores.
"""
import ctypes as C, ctypes.util, hashlib, json, os, random, resource, sys, time, subprocess, statistics as S
from pathlib import Path
from lxml import etree
r=C.CDLL('librsvg-2.so.2'); c=C.CDLL('libcairo.so.2'); g=C.CDLL('libgobject-2.0.so.0'); gl=C.CDLL('libglib-2.0.so.0')
p=C.c_void_p
def bind(lib,n,restype,*args):
 f=getattr(lib,n); f.restype=restype; f.argtypes=args; return f
class Rect(C.Structure): _fields_=[('x',C.c_double),('y',C.c_double),('width',C.c_double),('height',C.c_double)]
new=bind(r,'rsvg_handle_new_from_data',p,p,C.c_size_t,C.POINTER(p))
render=bind(r,'rsvg_handle_render_document',C.c_int,p,p,C.POINTER(Rect),C.POINTER(p))
unref=bind(g,'g_object_unref',None,p)
create=bind(c,'cairo_image_surface_create',p,C.c_int,C.c_int,C.c_int)
ctx=bind(c,'cairo_create',p,p); destroy=bind(c,'cairo_destroy',None,p)
flush=bind(c,'cairo_surface_flush',None,p); surf_destroy=bind(c,'cairo_surface_destroy',None,p)
get_data=bind(c,'cairo_image_surface_get_data',p,p); stride=bind(c,'cairo_image_surface_get_stride',C.c_int,p)

def worker(folder,width,run):
 paths=sorted(Path(folder,'scores').glob('*.svg')); random.Random(732+run).shuffle(paths)
 data=[(x.name,x.read_bytes()) for x in paths]; out={}; start=time.process_time_ns(); base=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
 for name,b in data:
  root=etree.fromstring(b); v=list(map(float,root.get('viewBox').split())); height=max(1,round(width*v[3]/v[2])); vp=Rect(0.,0.,width,height)
  buf=C.create_string_buffer(b); err=p(); t=time.perf_counter_ns(); handle=new(buf,len(b),C.byref(err)); t1=time.perf_counter_ns()
  if not handle: raise ValueError(f'Parse error {name}')
  surfaces=[]; renders=[]; pixel=None
  for _ in range(3):
   s=create(0,width,height); cr=ctx(s); a=time.perf_counter_ns(); ok=render(handle,cr,C.byref(vp),C.byref(err)); flush(s); z=time.perf_counter_ns()
   if not ok: raise ValueError(f'Render error {name}')
   renders.append((z-a)/1e6)
   h=hashlib.sha256(C.string_at(get_data(s),stride(s)*height)).hexdigest()
   if pixel is not None and h!=pixel: raise ValueError(f'Non deterministic {name}')
   pixel=h; destroy(cr); surf_destroy(s)
  unref(handle); out[name]={'parse_ms':(t1-t)/1e6,'cold_render_ms':renders[0],'warm_render_ms':S.median(renders[1:]),'sha256':pixel,'width':width,'height':height}
 return {'ref':folder,'width':width,'run':run,'rss_highwater_increment_KiB':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss-base,'rss_highwater_KiB':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,'total_process_cpu_ms':(time.process_time_ns()-start)/1e6,'files':out}
if __name__=='__main__':
 if len(sys.argv)>1: print(json.dumps(worker(sys.argv[1],int(sys.argv[2]),int(sys.argv[3])))); sys.exit()
 results=[]
 for w in [393,768]:
  for run in range(3):
   for folder in (['original','compact'] if run%2==0 else ['compact','original']):
    p=subprocess.run([sys.executable,__file__,folder,str(w),str(run)],capture_output=True,check=True,text=True); results.append(json.loads(p.stdout)); print('complete',folder,w,run,flush=True)
 Path('rsvg-results.json').write_text(json.dumps(results,indent=2))
