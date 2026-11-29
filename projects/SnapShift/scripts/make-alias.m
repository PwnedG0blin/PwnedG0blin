#import <Foundation/Foundation.h>
#import <CoreServices/CoreServices.h>
int main(int argc, char **argv) {
 @autoreleasepool {
  if (argc != 3) return 64;
  FSRef ref; Boolean directory = false;
  if (FSPathMakeRef((const UInt8*)argv[1], &ref, &directory) != noErr) return 1;
  AliasHandle alias = NULL;
  if (FSNewAlias(NULL, &ref, &alias) != noErr || !alias) return 2;
  HLock((Handle)alias);
  NSData *data = [NSData dataWithBytes:*alias length:GetHandleSize((Handle)alias)];
  HUnlock((Handle)alias); DisposeHandle((Handle)alias);
  if (strcmp(argv[2], "-") == 0) { fwrite(data.bytes, 1, data.length, stdout); return 0; }
  return [data writeToFile:[NSString stringWithUTF8String:argv[2]] atomically:YES] ? 0 : 3;
 }
}
