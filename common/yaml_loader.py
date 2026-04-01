"""
yaml_loader.py
Robot Framework custom library to load YAML test data files.

Usage in .robot file:
    Library    ${CURDIR}/../../common/yaml_loader.py

    ${data}=    Load Yaml File    test-data/test_data.yaml
"""
import yaml
import os


class yaml_loader:
    """Exposes a single keyword: Load Yaml File."""

    ROBOT_LIBRARY_SCOPE = "SUITE"

    def load_yaml_file(self, path: str) -> dict:
        """
        Load a YAML file and return its contents as a Python dict.
        Path is resolved relative to the project root (cwd when
        robot is executed). An absolute path is also accepted.
        Raises FileNotFoundError if the file does not exist.
        """
        if not os.path.isabs(path):
            path = os.path.join(os.getcwd(), path)

        if not os.path.exists(path):
            raise FileNotFoundError(f"YAML file not found: {path}")

        with open(path, encoding="utf-8") as fh:
            data = yaml.safe_load(fh)

        return data