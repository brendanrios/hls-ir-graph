import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from hls_ir_graph.graph.programl import resolve_tool


class ProgramlToolResolutionTest(unittest.TestCase):
    def test_explicit_file_and_path_lookup(self):
        with tempfile.TemporaryDirectory() as directory:
            tool = Path(directory) / "llvm2graph-16"
            tool.touch()
            self.assertEqual(resolve_tool(str(tool)), str(tool.resolve()))
        with patch("hls_ir_graph.graph.programl.shutil.which", return_value="/bin/tool"):
            self.assertEqual(resolve_tool("llvm2graph-16"), "/bin/tool")

    def test_missing_tool_fails_without_workspace_fallback(self):
        with patch("hls_ir_graph.graph.programl.shutil.which", return_value=None):
            with self.assertRaisesRegex(FileNotFoundError, "missing-tool"):
                resolve_tool("missing-tool")
