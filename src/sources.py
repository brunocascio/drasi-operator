import kopf
import subprocess
import tempfile
import yaml

def _apply_source(manifest):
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
    
def _delete_source(name):
  subprocess.run(["drasi", "delete", "source", name], capture_output=True, text=True, check=True)
  
@kopf.on.delete('drasi.solutions.dev', 'v1alpha1', 'drasisources')
def delete_source(name, namespace, **kwargs):
  _delete_source(name)

@kopf.on.create('drasi.solutions.dev', 'v1alpha1', 'drasisources')
@kopf.on.resume('drasi.solutions.dev', 'v1alpha1', 'drasisources')
def create_source(spec, name, namespace, **kwargs):
  manifest = spec.get("manifest")
  _apply_source(manifest)

@kopf.on.update('drasi.solutions.dev', 'v1alpha1', 'drasisources')
def update_source(spec, name, namespace, **kwargs):
  manifest = spec.get("manifest")
  # Delete first
  _delete_source(name)
  # Apply the new manifest
  _apply_source(manifest)
