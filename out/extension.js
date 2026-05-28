"use strict";
var __createBinding = (this && this.__createBinding) || (Object.create ? (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    var desc = Object.getOwnPropertyDescriptor(m, k);
    if (!desc || ("get" in desc ? !m.__esModule : desc.writable || desc.configurable)) {
      desc = { enumerable: true, get: function() { return m[k]; } };
    }
    Object.defineProperty(o, k2, desc);
}) : (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    o[k2] = m[k];
}));
var __setModuleDefault = (this && this.__setModuleDefault) || (Object.create ? (function(o, v) {
    Object.defineProperty(o, "default", { enumerable: true, value: v });
}) : function(o, v) {
    o["default"] = v;
});
var __importStar = (this && this.__importStar) || (function () {
    var ownKeys = function(o) {
        ownKeys = Object.getOwnPropertyNames || function (o) {
            var ar = [];
            for (var k in o) if (Object.prototype.hasOwnProperty.call(o, k)) ar[ar.length] = k;
            return ar;
        };
        return ownKeys(o);
    };
    return function (mod) {
        if (mod && mod.__esModule) return mod;
        var result = {};
        if (mod != null) for (var k = ownKeys(mod), i = 0; i < k.length; i++) if (k[i] !== "default") __createBinding(result, mod, k[i]);
        __setModuleDefault(result, mod);
        return result;
    };
})();
Object.defineProperty(exports, "__esModule", { value: true });
exports.activate = activate;
exports.deactivate = deactivate;
const vscode = __importStar(require("vscode"));
async function reopenActiveFileWithEncoding(encoding) {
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
async function toggleEncoding() {
    const editor = vscode.window.activeTextEditor;
    if (!editor) {
        await vscode.window.showInformationMessage('没有可切换编码的活动编辑器。');
        return;
    }
    const current = editor.document.encoding.toLowerCase();
    const target = current === 'gb2312' ? 'utf8' : 'gb2312';
    await reopenActiveFileWithEncoding(target);
}
function activate(context) {
    context.subscriptions.push(vscode.commands.registerCommand('encoding-toggle.toggleEncoding', toggleEncoding));
}
function deactivate() { }
