# Copyright 2026 Paul Maddern (paul@arcadegeek.co.uk)
"""HtmlWriter for Zombi.

This uses the loading screen for the logo, uses title-case section headers on
the game index, and makes the links between the hexadecimal and decimal loader
pages work.
"""

from os.path import dirname, join

from skoolkit.skoolhtml import HtmlWriter, T_LAYOUT


class ZombiHtmlWriter(HtmlWriter):
    def init(self):
        self._loader_snapshot = None

    def init_page(self, skoolkit, game):
        HtmlWriter.init_page(self, skoolkit, game)
        # SkoolKit's tools/publish.py doesn't convert the address in the
        # filename of a loader page.
        if 'Path' in skoolkit and skoolkit['page_id'].startswith('loader-Asm'):
            path, address = skoolkit['Path'][:-5].rsplit('/', 1)
            if game['alt_base'] == 'decimal':
                address = str(int(address, 16))
            else:
                address = '{:04X}'.format(int(address))
            skoolkit['Path'] = '{}/{}.html'.format(path, address)

    def format_template(self, name, fields):
        if name == T_LAYOUT and self._get_page_id() == 'GameIndex':
            for section in fields['sections']:
                if section['header'] == 'Other code':
                    section['header'] = 'Other Code'
        return HtmlWriter.format_template(self, name, fields)

    def expand_loader(self, text, index, cwd):
        # #LOADER
        # Replaces the current memory snapshot with that of the loading screen
        # in loader.skool. Use between #PUSHS and #POPS.
        if self._loader_snapshot is None:
            skoolfile = join(dirname(self.parser.skoolfile), 'loader.skool')
            self._loader_snapshot = self.parser.clone(skoolfile).snapshot
        self.snapshot = self._loader_snapshot.copy()
        return index, ''
