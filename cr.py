import os,sys,hashlib,plistlib
root=sys.argv[1]; files=[]
for dp,dn,fn in os.walk(root):
    if '_CodeSignature' in dp.split(os.sep): continue
    for f in fn:
        p=os.path.join(dp,f)
        if os.path.islink(p) or not os.path.isfile(p): continue
        files.append(os.path.relpath(p,root))
rules={'^.*':True,'^.*\\.lproj/':{'optional':True,'weight':1000.0},'^.*\\.lproj/locversion.plist$':{'omit':True,'weight':1100.0},'^Base\\.lproj/':{'weight':1010.0},'^version.plist$':True}
res={'files':{r:{'hash':hashlib.sha1(open(os.path.join(root,r),'rb').read()).digest()} for r in files},
 'files2':{r:{'hash2':hashlib.sha256(open(os.path.join(root,r),'rb').read()).digest()} for r in files},'rules':rules,'rules2':rules}
os.makedirs(os.path.join(root,'_CodeSignature'),exist_ok=True)
plistlib.dump(res,open(os.path.join(root,'_CodeSignature','CodeResources'),'wb'))
