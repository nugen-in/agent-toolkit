import * as vscode from 'vscode';

const PROVIDER_ID = 'nugen.mcp';
const SECRET_KEY = 'nugen.apiKey';
const ENV_VAR = 'NUGEN_API_KEY';
const AUTH_SERVERS = ['mcp-exec'];

export function activate(context: vscode.ExtensionContext): void {
  context.subscriptions.push(
    vscode.lm.registerMcpServerDefinitionProvider(PROVIDER_ID, {
      provideMcpServerDefinitions: async () => [
        new vscode.McpHttpServerDefinition('mcp-exec', vscode.Uri.parse('https://mcp.nugen.in/mcp'), {}, '2026.11.2'),
        new vscode.McpHttpServerDefinition('mcp-docs', vscode.Uri.parse('https://docs.nugen.in/mcp'), {}, '2026.11.2'),
      ],
      // The API key is only requested when the server is about to start.
      resolveMcpServerDefinition: async (server) => {
        if (!AUTH_SERVERS.includes(server.label)) {
          return server;
        }
        let key = process.env[ENV_VAR] ?? (await context.secrets.get(SECRET_KEY));
        if (!key) {
          key = await vscode.window.showInputBox({
            prompt: 'Enter your Nugen API key',
            password: true,
            ignoreFocusOut: true,
          });
          if (!key) {
            return undefined;
          }
          await context.secrets.store(SECRET_KEY, key);
        }
        if (server instanceof vscode.McpHttpServerDefinition) {
          server.headers = { ...server.headers, 'Authorization': 'Bearer ' + key };
        }
        return server;
      },
    }),
    vscode.commands.registerCommand('nugen.clearApiKey', async () => {
      await context.secrets.delete(SECRET_KEY);
      void vscode.window.showInformationMessage('Nugen SDK API key removed.');
    }),
  );
}

export function deactivate(): void {}
