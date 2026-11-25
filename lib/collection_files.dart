import 'dart:io';

import 'package:file_selector_platform_interface/file_selector_platform_interface.dart';
import 'package:flutter/services.dart';

const _android = MethodChannel('app.toolcollection/backup');
const _json = XTypeGroup(label: 'JSON 备份', extensions: ['json']);
const _markdown = XTypeGroup(label: 'Markdown 清单', extensions: ['md']);

Future<String?> chooseBackup() async {
  if (!Platform.isWindows) return _android.invokeMethod<String>('import');
  final file = await FileSelectorPlatform.instance.openFile(
    acceptedTypeGroups: [_json],
  );
  return file?.readAsString();
}

Future<bool> saveCollectionFile(String data, {bool markdown = false}) async {
  if (!Platform.isWindows) {
    return await _android.invokeMethod<bool>(
          markdown ? 'exportMarkdown' : 'export',
          {'data': data},
        ) ==
        true;
  }
  final location = await FileSelectorPlatform.instance.getSaveLocation(
    acceptedTypeGroups: [markdown ? _markdown : _json],
    options: SaveDialogOptions(
      suggestedName: markdown ? '大肥鱼收藏清单.md' : '大肥鱼收藏箱备份.json',
    ),
  );
  if (location == null) return false;
  await File(location.path).writeAsString(data);
  return true;
}
