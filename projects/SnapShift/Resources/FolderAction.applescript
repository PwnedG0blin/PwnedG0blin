on adding folder items to this_folder after receiving added_items
    repeat with an_item in added_items
        try
            set filePath to POSIX path of an_item
            ignoring case
                set isImage to filePath ends with ".heic" or filePath ends with ".heif"
            end ignoring
            if isImage then
                set worker to (POSIX path of (path to home folder)) & "Library/Application Support/SnapShift/SnapShiftWorker"
                do shell script "/usr/bin/nohup " & quoted form of worker & " --convert " & quoted form of filePath & " >/dev/null 2>&1 </dev/null &"
            end if
        end try
    end repeat
end adding folder items to
