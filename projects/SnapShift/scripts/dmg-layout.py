from pathlib import Path
import sys
from ds_store import DSStore
import subprocess
import os
root = Path(sys.argv[1]).resolve()
with DSStore.open(str(root / '.DS_Store'), 'w+') as store:
    store['.']['vSrn'] = ('long', 1)
    store['.']['vstl'] = ('type', b'icnv')
    store['.']['bwsp'] = {'ShowToolbar': False, 'ShowStatusBar': False, 'ShowSidebar': False, 'ContainerShowSidebar': False, 'ShowTabView': False, 'ShowPathbar': False, 'WindowBounds': '{{180, 110}, {540, 348}}'}
    store['.']['icvp'] = {'viewOptionsVersion': 1, 'backgroundType': 2,
        'backgroundImageAlias': subprocess.check_output([os.environ['SNAPSHIFT_ALIAS_TOOL'], str(root / '.background/background.png'), '-']),
        'backgroundColorRed': 1.0, 'backgroundColorGreen': 1.0, 'backgroundColorBlue': 1.0, 'iconSize': 96.0, 'textSize': 12.0, 'gridSpacing': 100.0,
        'gridOffsetX': 0.0, 'gridOffsetY': 0.0, 'arrangeBy': 'none',
        'labelOnBottom': True, 'showIconPreview': True, 'showItemInfo': False}
    for name, position in {'SnapShift.app': (130, 210), 'Applications': (410, 210)}.items():
        store[name]['Iloc'] = position
