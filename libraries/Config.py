"""
Config Library
Handles configuration management for the test suite.
"""

from pathlib import Path
import yaml


class Config:
    """Configuration management class for Robot Framework"""

    ROBOT_LIBRARY_SCOPE = "GLOBAL"

    def load(self, config_path: str) -> dict:
        """Load configuration from YAML file
        
        Args:
            config_path: Path to YAML configuration file
            
        Returns:
            Dictionary containing parsed YAML configuration
        """
        config_file = Path(config_path).resolve()
        return yaml.safe_load(config_file.read_text(encoding="utf-8"))