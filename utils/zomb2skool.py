#!/usr/bin/env python3
# Copyright 2026 Paul Maddern (paul@arcadegeek.co.uk)
import sys
import os
import argparse
import textwrap
from collections import OrderedDict

try:
    from skoolkit.snapshot import get_snapshot
    from skoolkit import tap2sna
except ImportError:
    SKOOLKIT_HOME = os.environ.get('SKOOLKIT_HOME')
    if not SKOOLKIT_HOME:
        sys.stderr.write('SKOOLKIT_HOME is not set; aborting\n')
        sys.exit(1)
    if not os.path.isdir(SKOOLKIT_HOME):
        sys.stderr.write('SKOOLKIT_HOME={}; directory not found\n'.format(SKOOLKIT_HOME))
        sys.exit(1)
    sys.path.insert(0, SKOOLKIT_HOME)
    from skoolkit.snapshot import get_snapshot
    from skoolkit import tap2sna

ZOMBI_HOME = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BUILD_DIR = '{}/sources'.format(ZOMBI_HOME)
ZOMBI_Z80 = '{}/Zombi.z80'.format(ZOMBI_HOME)

# The room names, starting from room $01.
ROOMS = (
    'Basement stairs',
    'Basement corridor',
    'Basement corridor',
    'Basement corridor',
    'Basement corridor',
    'Basement corridor',
    'Basement corridor',
    'Basement lift',
    'Basement corridor',
    'Basement corridor',
    'Cold store',
    'Basement corridor',
    'Basement corridor',
    'Basement corridor',
    'Basement corridor',
    'Basement corridor',
    'Fuse box',
    'Stairs to the basement',
    'First level corridor',
    'Food shop',
    'Bookshop',
    'First level corridor',
    'First level corridor',
    'First level corridor',
    'First level escalator',
    'Plant shop',
    'First level corridor',
    'Optician',
    'Hi-fi shop',
    'First level corridor',
    'First level corridor',
    'First level corridor',
    'First level lift',
    'Furniture shop',
    'Restaurant',
    'Second level lift',
    'Second level corridor',
    'Hardware shop',
    'Computer shop',
    'Second level corridor',
    'Gun shop',
    'Second level corridor',
    'Second level corridor',
    'Second level corridor',
    'Second level escalator',
    'Balcony',
    'Office',
    'Video shop',
    'Third level lift',
    'Third level corridor',
    'Pharmacy',
    'Third level corridor',
    'Sports shop',
    'Third level corridor',
    'Third level corridor',
    'Third level corridor',
    'Third level escalator',
    'Electronics shop',
    'Control room',
    'Fourth level escalator',
    'Way to the roof',
    'Roof',
    'Lift',
    'Left entrance',
    'Main entrance',
    'Right entrance',
    'Outside',
    'Outside',
    'Outside',
    'Outside',
    'Outside',
    'Outside',
    'Outside',
    'Outside',
    'First truck cab',
    'Helicopter cockpit',
    'First truck',
    'Van',
    'Crowd of zombies',
    'Second truck cab',
    'Third truck cab',
    'Second truck',
    'Third truck'
)

# The object names, starting from object $00.
OBJECTS = (
    'First truck door',
    'Helicopter door',
    'Helicopter fuel cap',
    'Restaurant window',
    'Hardware shop window',
    'Fuse box',
    'Medicine cabinet',
    'Cupboard',
    'Tool drawer',
    'Rifle',
    'Pistol',
    'Revolver',
    'Torch',
    'Hammer',
    'Sledgehammer',
    'Shopping trolley',
    'Walkie-talkie',
    'Video cassette',
    'Hose',
    'Gloves',
    'Jerry can',
    'Cage trolley',
    'First aid kit',
    'Fuse',
    'Binoculars',
    "Alexandre's body",
    "Sylvie's body",
    "Yannick's body",
    "Patrick's body",
    'Lift keys',
    'Rope',
    'Book',
    'Screwdriver',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'First truck key',
    'Second truck key',
    'Third truck key',
    'Bed',
    'Helicopter control stick',
    'Video recorder',
    'Television screen',
    'First truck ignition',
    'Second truck ignition',
    'Third truck ignition',
    'Helicopter fuel gauge',
    'Van fuel cap',
    'Power switch',
    'Basement lift button',
    'First level lift button',
    'Second level lift button',
    'Third level lift button',
    'Fourth level lift button',
    'Lift sign',
    'Computer',
    'Hanging meat',
    'Bottles',
    'Restaurant table drink',
    'Restaurant table food',
    'Helicopter key',
    'Second truck door',
    'Third truck door',
    'First truck pedal',
    'Second truck pedal',
    'Third truck pedal',
    'Lift up button',
    'Lift down button',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body',
    'Zombie body'
)

# The image name for each graphic, by its offset from $F730. These match the
# names in zomb.ctl, so that the images are shared.
GRAPHICS = {
    0x0000: 'truck-door',
    0x0040: 'helicopter-door',
    0x0080: 'fuel-cap',
    0x00A0: 'restaurant-window',
    0x00E0: 'hardware-window',
    0x0120: 'fuse-box',
    0x0140: 'medicine-cabinet',
    0x0160: 'cupboard',
    0x01A0: 'tool-drawer',
    0x01C0: 'rifle',
    0x0200: 'pistol',
    0x0220: 'revolver',
    0x0240: 'torch',
    0x0260: 'hammer',
    0x0280: 'sledgehammer',
    0x02C0: 'shopping-trolley',
    0x0300: 'walkie-talkie',
    0x0320: 'video-cassette',
    0x0340: 'hose',
    0x0360: 'gloves',
    0x0380: 'jerry-can',
    0x03A0: 'cage-trolley',
    0x03E0: 'first-aid-kit',
    0x0400: 'fuse',
    0x0420: 'binoculars',
    0x0440: 'characters-body',
    0x0480: 'lift-keys',
    0x04A0: 'rope',
    0x04C0: 'book',
    0x04E0: 'screwdriver',
    0x0500: 'zombie-body',
    0x0540: 'truck-key',
    0x0560: 'bed',
    0x05A0: 'video-recorder',
    0x05E0: 'television-screen',
    0x0620: 'truck-ignition',
    0x0640: 'fuel-gauge',
    0x0660: 'power-switch',
    0x0680: 'helicopter-key',
    0x06A0: 'van-fuel-cap'
}

CHARACTERS = ('Alexandre', 'Sylvie', 'Yannick', 'Patrick')

# Bits 0-5 of the room flags. A bit is set when there is no way out.
EXITS = ('up the stairs', 'down the stairs', 'left', 'forwards', 'right',
         'backwards')

# Bits 6-7 of the room flags.
LIGHTING = (
    'Lit during the day, or by the power.',
    'Always lit.',
    'Lit during the day.',
    'Lit by the power.'
)

TILE_OFFSETS = 0x98B6
TILE_WIDTHS = 0x9A78
TILE_HEIGHTS = 0x9B59
TILES = 0x9C3A
LAYOUTS = 0xC274
ROOM_FLAGS = 0xDFD1
ROOM_LINKS = 0xE064
OBJECT_DATA = 0xF420
OBJECT_GRAPHICS = 0xF730

# The objects which the code points at directly.
OBJECT_LABELS = {
    0x11: 'Object_VideoCassette',
    0x14: 'Object_JerryCan',
    0x17: 'Object_Fuse',
    0x19: 'Object_AlexandresBody',
    0x1E: 'Object_Rope',
    0x21: 'Object_FirstZombieBody',
    0x2B: 'Object_FirstTruckKey',
    0x2C: 'Object_SecondTruckKey',
    0x2D: 'Object_ThirdTruckKey',
    0x43: 'Object_HelicopterKey',
    0x4B: 'Object_EleventhZombieBody'
}

# The objects whose flags are used directly, by the code or by the room links.
FLAGGED_OBJECTS = (
    0x00, 0x01, 0x02, 0x03, 0x04, 0x14, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35,
    0x36, 0x37, 0x44, 0x45
)

# The room flags which change when a truck blocks a door.
FLAGS_LABELS = {
    0xDFE3: 'RoomFlags_MainEntranceCorridor',
    0xDFEF: 'RoomFlags_RightEntranceCorridor',
    0xDFF0: 'RoomFlags_LeftEntranceCorridor',
    0xE022: 'RoomFlags_SecondTruck'
}

# The pointers to the new room which change when a truck moves.
LINK_LABELS = {
    0xE080: 'RoomLink_FirstTruck',
    0xE086: 'RoomLink_SecondTruck',
    0xE08C: 'RoomLink_ThirdTruck'
}


def wrap(text):
    # Continuation lines start with a dot and a space.
    return textwrap.wrap(text, 80, subsequent_indent='. ',
                         break_long_words=False, break_on_hyphens=False)


def lower(name):
    # Lower the first letter, but not for the characters' names.
    if name.startswith(CHARACTERS):
        return name
    return name[0].lower() + name[1:]


def image(addr, width, height, name):
    # The width is in bytes and the height is in pixels.
    rows = (height + 7) // 8
    last = addr + (rows - 1) * width * 8 + width - 1
    spec = f'${addr:04X}'
    if last > addr:
        spec += f'-${last:04X}-$01'
        if rows > 1:
            spec += f'-${width * 8:02X}'
    crop = f'{{,,,${height * 4:02X}}}' if height % 8 else ''
    return f'#UDGARRAY${width:02X},$38,$04,${width:02X}({spec}){crop}({name})'


class Zombi:
    def __init__(self, snapshot):
        self.snapshot = snapshot

    def word(self, addr):
        return self.snapshot[addr] + self.snapshot[addr + 1] * 0x100

    def get_tile(self, tile):
        # The offsets are stored high byte first.
        addr = TILE_OFFSETS + tile * 2
        offset = self.snapshot[addr] * 0x100 + self.snapshot[addr + 1]
        return image(TILES + offset, self.snapshot[TILE_WIDTHS + tile],
                     self.snapshot[TILE_HEIGHTS + tile], f'tile-{tile:02x}')

    def get_layouts(self):
        lines = [
            f'b ${LAYOUTS:04X} Room Layouts',
            f'@ ${LAYOUTS:04X} label=RoomLayouts',
            *wrap(f'D ${LAYOUTS:04X} The tiles in each room. Each entry is the '
                  'tile number, followed by the horizontal and vertical '
                  'position to draw it at.')
        ]
        addr = LAYOUTS
        for room, name in enumerate(ROOMS, 1):
            lines.append(f'N ${addr:04X} Room #N${room:02X}: {name}.')
            while self.snapshot[addr] != 0xFF:
                tile, x, y = self.snapshot[addr:addr + 3]
                lines += [
                    f'  ${addr:04X},$03 Tile #N${tile:02X} at '
                    f'#N(${x:02X}),#N${y:02X}.',
                    f'. {self.get_tile(tile)}'
                ]
                addr += 3
            lines.append(f'  ${addr:04X},$01 Terminator.')
            addr += 1
        return lines

    def get_room_flags(self):
        lines = [
            f'b ${ROOM_FLAGS:04X} Room Flags',
            f'@ ${ROOM_FLAGS:04X} label=Table_RoomFlags',
            *wrap(f'D ${ROOM_FLAGS:04X} One byte for each room (starting from '
                  'room #N$01). Bits 0-5 are set when there is no way out of '
                  'the room in that direction, and bits 6-7 are the type of '
                  'lighting.'),
            '. #TABLE(default,centre,centre)',
            '. { =h Bit | =h Direction }',
            *(f'. {{ {bit} | {text[0].upper()}{text[1:]} }}'
              for bit, text in enumerate(EXITS)),
            '. TABLE#'
        ]
        for room, name in enumerate(ROOMS, 1):
            addr = ROOM_FLAGS + room - 1
            flags = self.snapshot[addr]
            exits = [text for bit, text in enumerate(EXITS)
                     if not flags & 1 << bit]
            if len(exits) > 1:
                exits[-2:] = [' and '.join(exits[-2:])]
            text = f'Exits: {", ".join(exits)}.' if exits else 'No exits.'
            if addr in FLAGS_LABELS:
                lines.append(f'@ ${addr:04X} label={FLAGS_LABELS[addr]}')
            lines += wrap(f'  ${addr:04X},$01,b$01 Room #N${room:02X}: {name}. '
                          f'{text} {LIGHTING[flags >> 6]}')
        return lines

    def get_room_links(self):
        lines = [
            f'b ${ROOM_LINKS:04X} Room Links',
            f'@ ${ROOM_LINKS:04X} label=Table_RoomLinks',
            *wrap(f'D ${ROOM_LINKS:04X} Links between rooms which are not next '
                  'to each other on the map. Each entry is the direction, the '
                  'room number, a pointer to the flags of the object which has '
                  'to be open, and a pointer to the new room.')
        ]
        directions = {0x01: 'right', 0x02: 'left', 0x04: 'down or backwards',
                      0x08: 'up or forwards'}
        addr = ROOM_LINKS
        while self.snapshot[addr]:
            direction, room = self.snapshot[addr:addr + 2]
            flags = self.word(addr + 2)
            place = self.word(addr + 4)
            door = (flags - OBJECT_DATA) // 7
            new_room = self.snapshot[place]
            lines += wrap(
                f'N ${addr:04X} From the {lower(ROOMS[room - 1])} (room '
                f'#N${room:02X}) to the {lower(ROOMS[new_room - 1])} (room '
                f'#N${new_room:02X}), using the {lower(OBJECTS[door])} '
                f'(#N${door:02X}).')
            lines += [
                f'  ${addr:04X},$01 Direction: {directions[direction]}.',
                f'  ${addr + 1:04X},$01 Room #N${room:02X}.',
                f'W ${addr + 2:04X},$02 Flags: #R${flags:04X}.'
            ]
            if addr + 4 in LINK_LABELS:
                lines.append(
                    f'@ ${addr + 4:04X} label={LINK_LABELS[addr + 4]}')
            lines.append(f'W ${addr + 4:04X},$02 New room: #R${place:04X}.')
            addr += 6
        lines.append(f'  ${addr:04X},$01 Terminator.')
        return lines

    def get_location(self, location):
        if location >= 0xFC:
            return f'Held by {CHARACTERS[location - 0xFC]}.'
        if location & 0x80:
            container = location & 0x7F
            return (f'Inside the {lower(OBJECTS[container])} '
                    f'(#N${container:02X}).')
        return f'Location: {lower(ROOMS[location - 1])} (room #N${location:02X}).'

    def get_objects(self):
        lines = [
            f'g ${OBJECT_DATA:04X} Objects',
            f'@ ${OBJECT_DATA:04X} label=Objects',
            *wrap(f'D ${OBJECT_DATA:04X} There are #N${len(OBJECTS):02X} '
                  'objects, with seven bytes for each one: the location, the '
                  'size (the width in bytes is in the high nibble and the '
                  'height in characters is in the low nibble), the offset of '
                  f'the graphic from #R${OBJECT_GRAPHICS:04X} (two bytes), the '
                  'horizontal and vertical position, and the flags. The '
                  'location is a room number, or #N$FC-#N$FF for each '
                  'character, or an object number with bit 7 set for inside a '
                  "container. It is #N$00 for the bodies, as they aren't "
                  'anywhere yet.'),
            f'N ${OBJECT_DATA:04X} The flags are:',
            '. #TABLE(default,centre,centre)',
            '. { =h Bit | =h Meaning }',
            '. { 0 | Unlocked (ignitions) or full (jerry can) }',
            '. { 4 | Container }',
            '. { 5 | Can be opened or switched on }',
            '. { 6 | Can be picked up }',
            '. { 7 | Visible or open }',
            '. TABLE#'
        ]
        for number, name in enumerate(OBJECTS):
            addr = OBJECT_DATA + number * 7
            location, size = self.snapshot[addr:addr + 2]
            offset = self.word(addr + 2)
            x, y, flags = self.snapshot[addr + 4:addr + 7]
            length = 6 if number in FLAGGED_OBJECTS else 7
            text = f'  ${addr:04X},${length:02X} #N${number:02X}: {name}.'
            if location:
                text += f' {self.get_location(location)}'
                if location < 0x80:
                    text += f' Position: #N(${x:02X}),#N${y:02X}.'
                if flags & 0x40:
                    text += ' Can be picked up.'
                if flags & 0x10:
                    text += ' Container.'
                elif name == 'Television screen':
                    text += ' Can be switched on.'
                elif flags & 0x20 and not name.endswith('ignition'):
                    text += ' Can be opened.'
            if number in OBJECT_LABELS:
                lines.append(f'@ ${addr:04X} label={OBJECT_LABELS[number]}')
            lines += wrap(text)
            # The bodies aren't anywhere yet, and they all look the same.
            if not location:
                continue
            # The lift buttons and so on are part of the room, so they have no
            # graphic. The truck doors are the only ones with an offset of zero.
            if offset or name.endswith('truck door'):
                lines.append('. ' + image(OBJECT_GRAPHICS + offset, size >> 4,
                                          (size & 0x0F) * 8, GRAPHICS[offset]))
            if number in FLAGGED_OBJECTS:
                label = ''.join(word.capitalize() for word in name.split())
                lines += [
                    f'@ ${addr + 6:04X} label=Object_{label}_Flags',
                    f'  ${addr + 6:04X},$01,b$01 Flags.'
                ]
        return lines


def run(subcommand):
    if not os.path.isdir(BUILD_DIR):
        os.mkdir(BUILD_DIR)
    if not os.path.isfile(ZOMBI_Z80):
        tap2sna.main(('-d', ZOMBI_HOME, '@{}/zombi.t2s'.format(ZOMBI_HOME)))
    zombi = Zombi(get_snapshot(ZOMBI_Z80))
    ctlfile = '{}/{}.ctl'.format(BUILD_DIR, subcommand)
    lines = getattr(zombi, methods[subcommand][0])()
    with open(ctlfile, 'wt') as f:
        f.write('\n'.join(lines) + '\n')


###############################################################################
# Begin
###############################################################################
methods = OrderedDict((
    ('layouts', ('get_layouts', 'Room Layouts (49780-50756)')),
    ('objects', ('get_objects', 'Objects (62496-63272)')),
    ('room_flags', ('get_room_flags', 'Room Flags (57297-57379)')),
    ('room_links', ('get_room_links', 'Room Links (57444-57492)'))
))
subcommands = '\n'.join('  {} - {}'.format(k, v[1]) for k, v in methods.items())
parser = argparse.ArgumentParser(
    usage='%(prog)s SUBCOMMAND',
    description="Produce a ctl file snippet for \"Zombi\". SUBCOMMAND must be one of:\n\n{}".format(
        subcommands),
    formatter_class=argparse.RawTextHelpFormatter,
    add_help=False
)
parser.add_argument('subcommand', help=argparse.SUPPRESS, nargs='?')
namespace, unknown_args = parser.parse_known_args()
if unknown_args or namespace.subcommand not in methods:
    parser.exit(2, parser.format_help())
run(namespace.subcommand)
