/*
 * ffinder Copyright (c) 2023-2025 GerrysApps.com  
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 *
 * This program is also subject to the following additional terms under
 * GPLv3 Section 7:
 *
 *   If you distribute this or a modified version of this program, you must
 *   include a prominent notice stating that the original version of this
 *   software, ffinder, is available at GerrysApps.com. This notice 
 *   must be reasonably prominent, such as a notice displayed within the
 *   "About" section of the application or in accompanying documentation.
 */

// ignore_for_file: curly_braces_in_flow_control_structures, avoid_print
import 'dart:core';
import 'package:ffinder/cache.dart';
import 'package:ffinder/tabdefinition.dart';

import 'filespec.dart';

// TODO be able to search for folders, doesn't work for root folder
class Search {
  static List<String> ignore = [];
  List<FileSpec> files = List.of([]);

  //_____________________________________________________________________________
  void clear(TabDefinition mytabdef) {
    Cache.get().clear(mytabdef);
  }

  //______________________________________________________________________________
  bool cached(String name, int index) {
    return Cache.get().cached(name, index);
  }

// TODO always add root folders?
  //_____________________________________________________________________________
  Future<List<FileSpec>> searchForFilesAndFolders(String search, TabDefinition tabdef) async {
    //_tabdef = tabdef;
    files.clear();

    List<FileSpec> allfiles = await Cache.get().getAllHash(tabdef);
    List<String> searches = _tokenize(search);

    for (var fspec in allfiles) 
    { 
      if (fspec.filename.isEmpty) {
        if (_matchSearch(searches, fspec.path)) {
            files.add(fspec);
            continue;
        }
      }

      if (fspec.filename.isEmpty)
          continue;

      int dot = fspec.filename.lastIndexOf(".");
      if (dot < 1)
          continue;
      var dotsuffix = fspec.filename.substring(dot);
      if (!_suffixMatch(tabdef.suffixes, dotsuffix))
          continue;

      if (_matchSearch(searches, fspec.filename) || _matchSearch(searches, fspec.path)) 
      {
          // TODO if this is the first file in a folder that is a match, also add the folder
          /* Not easy!
          if (lastfolderadded != fspec.path) {
            var fs = FileSpec(filename: fspec.filename, path: fspec.path, date: fspec.datetime, size: 0);
            lastfolderadded = fspec.path;
            files.add(fs);
          }
          */
        files.add(fspec);
      }
    }
    return files;
  }

  bool _suffixMatch(List<String> suffixes, String dotsuffix) {
    if (suffixes.isEmpty) return true;
    for (String suf in suffixes) {
      if (dotsuffix.toLowerCase().endsWith(suf.toLowerCase())) {
        return true;
      }
    }
    return false;
  }

  // tokenize the search, with support for double quotes for searches that include the space character
  List<String> _tokenize(String search) {
    List<String> words = [];
    if (search.isEmpty) {
      return words;
    }

    // look for double quotes
    int sdq = search.indexOf('"');
    int edq;
    sdq == -1 ? edq = -1 : edq = search.indexOf('"', sdq + 1);
    while (sdq > -1 && edq > -1) {
      String a = search.substring(0, sdq);
      String m = search
          .substring(sdq, edq)
          .replaceAll(' ', '/'); // filename can't have slashes! nice!
      String z = search.substring(edq);
      search = '$a$m$z';

      sdq = search.indexOf('"', edq + 1);
      sdq == -1 ? edq = -1 : edq = search.indexOf('"', sdq + 1);
    }

    search = search.replaceAll('"', '');
    words = search.split(' ');
    for (int i = 0; i < words.length; i++) {
      words[i] = words[i].replaceAll('/', ' ');
    }

    return words;
  }

  bool _matchSearch(List<String> searches, String filename) {
    int start = 0;
    for (int i = 0; i < searches.length; i++) {
      String search = searches[i]; 
      int index = filename.toLowerCase().indexOf(search.toLowerCase(), start);
      if (index < 0) 
        return false;
      if (searches.length == 1 && search.length == 3) { 
          // if (!filename.endsWith(search))
          // if all that is entered is a suffix, require an exact match TODO: really? no it fails for some reason
          // return false; 
      }
      start = index + 1; // TODO care about order or not?
    }
    return true;
  }
}
