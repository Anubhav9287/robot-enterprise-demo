"""
Desktop VSCode Library
Custom library for automating VSCode desktop interactions on macOS.
"""

import subprocess
from pathlib import Path


class DesktopVSCode:
    """Library for VSCode automation with Robot Framework support"""

    ROBOT_LIBRARY_SCOPE = "GLOBAL"

    def ensure_workspace(self, workspace_path: str) -> str:
        """Create workspace directory if it doesn't exist
        
        Args:
            workspace_path: Path to workspace directory
            
        Returns:
            Absolute path to the workspace
        """
        p = Path(workspace_path).resolve()
        p.mkdir(parents=True, exist_ok=True)
        return str(p)

    def create_file(self, workspace_path: str, filename: str, content: str) -> str:
        """Create a file in the workspace with specified content
        
        Args:
            workspace_path: Path to workspace directory
            filename: Name of file to create
            content: Content to write to file
            
        Returns:
            Absolute path to created file
        """
        ws = Path(workspace_path).resolve()
        file_path = ws / filename
        file_path.write_text(content, encoding="utf-8")
        return str(file_path)

    def open_in_vs_code(self, workspace_path: str) -> None:
        """Open workspace in VS Code
        
        Note: Requires VS Code `code` CLI in PATH.
        Install via: VS Code -> Cmd+Shift+P -> "Shell Command: Install 'code' command in PATH"
        
        Args:
            workspace_path: Path to workspace directory
        """
        try:
            subprocess.run(["code", str(Path(workspace_path).resolve())], check=True)
        except FileNotFoundError:
            raise Exception("VS Code 'code' command not found in PATH. Please install it first.")
        except subprocess.CalledProcessError as e:
            raise Exception(f"Failed to open VS Code: {e}")

    def focus_vs_code(self) -> None:
        """Bring VS Code to the front on macOS"""
        script = 'tell application "Visual Studio Code" to activate'
        subprocess.run(["osascript", "-e", script], check=False)