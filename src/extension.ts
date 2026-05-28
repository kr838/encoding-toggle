import * as vscode from 'vscode';

async function reopenActiveFileWithEncoding(
  encoding: 'utf8' | 'gb2312'
): Promise<void> {
  const editor = vscode.window.activeTextEditor;
  if (!editor) {
    await vscode.window.showInformationMessage('没有可切换编码的活动编辑器。');
    return;
  }

  const document = editor.document;
  if (document.uri.scheme !== 'file') {
    await vscode.window.showInformationMessage('当前文档不是本地文件，不能按编码重新打开。');
    return;
  }

  if (document.isDirty) {
    await vscode.window.showWarningMessage('当前文件有未保存修改，请先保存后再切换打开编码。');
    return;
  }

  const reopened = await vscode.workspace.openTextDocument(document.uri, {
    encoding
  });

  await vscode.window.showTextDocument(reopened, {
    viewColumn: editor.viewColumn,
    preserveFocus: false,
    preview: false
  });
}

async function toggleEncoding(): Promise<void> {
  const editor = vscode.window.activeTextEditor;
  if (!editor) {
    await vscode.window.showInformationMessage('没有可切换编码的活动编辑器。');
    return;
  }

  const current = editor.document.encoding.toLowerCase();
  const target = current === 'gb2312' ? 'utf8' : 'gb2312';
  await reopenActiveFileWithEncoding(target);
}

export function activate(context: vscode.ExtensionContext): void {
  context.subscriptions.push(
    vscode.commands.registerCommand('encoding-toggle.toggleEncoding', toggleEncoding)
  );
}

export function deactivate(): void {}
