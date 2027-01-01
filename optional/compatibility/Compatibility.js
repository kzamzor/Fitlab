// Windows Script Host helper for the Fit Lab batch installer.
function ask(prompt) {
    WScript.StdOut.Write(prompt + " ");
    return WScript.StdIn.ReadLine().replace(/^\s+|\s+$/g,"").toLowerCase();
}
function check(ok,msg) { if (!ok) throw new Error(msg); }
function run() {
    var fs = new ActiveXObject("Scripting.FileSystemObject");
    var mod = ask("1 Extended Shops   2 Modmee   Q Quit");
    if (mod=="q") return;
    check(mod=="1" || mod=="2","Invalid mod.");
    var es = mod=="1", key = es ? "play_as_body" : "shape";
    WScript.StdOut.Write("Paste the folder containing vise_core.dll: ");
    var root = WScript.StdIn.ReadLine().replace(/^\s+|\s+$/g,"").replace(/^"(.*)"$/,"$1");
    check(root && fs.FileExists(fs.BuildPath(root,"vise_core.dll")),"Invalid VISE folder.");
    var file = fs.BuildPath(root,es ? "plugins\\ExtendedShops\\ExtendedShops.ini" : "plugins\\modmee.ini");
    var backup = file+".fitlab-original";
    var node = new ActiveXObject("Msxml2.DOMDocument.6.0").createElement("data");
    node.dataType="bin.hex";
    function stream() {
        var s=new ActiveXObject("ADODB.Stream");
        s.Type=1; s.Open(); return s;
    }
    function read(path) {
        check(fs.FileExists(path),"Missing file: "+path);
        var f=fs.GetFile(path);
        check(!(f.Attributes & 1024) && f.Size>0 && f.Size<=4194304,"Unsupported file or size.");
        var s=stream();
        s.LoadFromFile(path); node.nodeTypedValue=s.Read(); s.Close();
        return node.text.replace(/\s/g,"").toLowerCase();
    }
    // One code unit per byte keeps comments, UTF-8 and line endings intact.
    var raw=read(file);
    var text=raw.replace(/../g,function(pair){return String.fromCharCode(parseInt(pair,16));});
    check(text.indexOf("\x00")==-1,"Unsupported encoding.");
    var start=raw.substr(0,6)=="efbbbf"?3:0, end=text.length;
    if(es){
        var re=/^[ \t]*\[([^\]\r\n]+)\][^\n]*/gm, block=text.substr(start), hit, found=false, offset=start;
        while((hit=re.exec(block))!=null){
            if(found && end==text.length) end=offset+hit.index;
            if(hit[1].toLowerCase()=="extendedshops"){
                check(!found,"Duplicate ExtendedShops section.");
                found=true; start=offset+hit.index;
            }
        }
        check(found,"Missing ExtendedShops section.");
    }
    var section=text.substring(start,end);
    var prefix="^[ \\t]*"+key+"[ \\t]*=[ \\t]*";
    var keys=section.match(new RegExp(prefix,"gim"));
    var match=new RegExp("("+prefix+")([01])[ \\t]*(?:[#;][^\\r\\n]*)?\\r?$","im").exec(section);
    check(keys && keys.length==1 && match,"Missing, duplicate or unsupported "+key+".");
    var pos=2*(start+match[1].length+match.index);
    function edit(value){return raw.substring(0,pos)+value+raw.substr(pos+2);}
    WScript.Echo(file+"\nCurrent setting: "+key+"="+match[2]);
    var action=ask("A Apply (set to 0)   R Restore original   Q Quit");
    if(action=="q") return;
    check(action=="a" || action=="r","Unknown action.");
    var restore=action=="r", next=restore?read(backup):edit("30");
    if(next==raw){WScript.Echo("Already set. No changes.");return;}
    if(restore) check(next==edit("31"),"Other settings changed. Restore this key manually.");
    else if(fs.FileExists(backup)) check(read(backup)==raw,"Existing backup differs. Edit manually.");
    if(ask("Write "+key+"="+(restore?"1":"0")+"? [Y/N]")!="y") return;
    check(read(file)==raw,"File changed. Try again.");
    if(!restore && !fs.FileExists(backup)) fs.CopyFile(file,backup,false);
    check(read(backup)==(restore?next:raw),"Backup verification failed.");
    var tmp=fs.BuildPath(fs.GetParentFolderName(file),fs.GetTempName());
    var out=stream(); node.text=next; out.Write(node.nodeTypedValue); out.SaveToFile(tmp,1); out.Close();
    check(read(tmp)==next && read(file)==raw,"File changed or staging failed.");
    WScript.Echo("Backup: "+backup);
    fs.CopyFile(tmp,file,true);
    check(read(file)==next,"Write verification failed. Check your backup.");
    fs.DeleteFile(tmp);
    WScript.Echo("Verified "+key+"="+(restore?"1":"0"));
}
try { run(); } catch(e) { WScript.Echo("Stopped: "+e.message); WScript.Quit(1); }
