import kopf
import subprocess
import tempfile
import yaml

def apply_drasi_manifest(manifest):
  """Apply a Drasi manifest using temporary file."""
  if not manifest:
    raise kopf.PermanentError(f"Manifest must be set. Got {manifest!r}.")
  
  with tempfile.NamedTemporaryFile(mode='w', suffix='.yaml', delete=False, delete_on_close=True) as temp_file:
    temp_file.write(yaml.dump(manifest))
    temp_file_path = temp_file.name
  
  res = subprocess.run(
    ["drasi", "apply", "-f", temp_file_path],
    capture_output=True,
    text=True
  )
  
  temp_file.close()
  
  if res.returncode != 0:
    raise kopf.PermanentError(f"Failed to apply Drasi manifest: {res.stderr!r}")