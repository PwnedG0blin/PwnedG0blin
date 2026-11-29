import AppKit
let image=NSImage(size:NSSize(width:540,height:320));image.lockFocus()
NSColor(calibratedWhite:0.94,alpha:1).setFill();NSRect(x:0,y:0,width:540,height:320).fill()
NSColor(calibratedWhite:0.45,alpha:1).setStroke();let p=NSBezierPath();p.lineWidth=0.8;p.setLineDash([2,3],count:2,phase:0)
p.move(to:NSPoint(x:245,y:100));p.line(to:NSPoint(x:270,y:100));p.line(to:NSPoint(x:270,y:88));p.line(to:NSPoint(x:290,y:110));p.line(to:NSPoint(x:270,y:132));p.line(to:NSPoint(x:270,y:120));p.line(to:NSPoint(x:245,y:120));p.close();p.stroke();image.unlockFocus()
let rep=NSBitmapImageRep(data:image.tiffRepresentation!)!;try rep.representation(using:.png,properties:[:])!.write(to:URL(fileURLWithPath:CommandLine.arguments[1]))
