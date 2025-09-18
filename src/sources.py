from utils import apply_drasi_manifest
import kopf
import subprocess
  
@kopf.on.delete('drasi.solutions.dev', 'v1alpha1', 'drasisources')
def delete_source(spec, name, namespace, **kwargs):
  drasi_manifest_name = spec.get("manifest").get("name")
  subprocess.run(["drasi", "delete", "source", drasi_manifest_name], capture_output=True, text=True, check=True)

@kopf.on.create('drasi.solutions.dev', 'v1alpha1', 'drasisources')
@kopf.on.resume('drasi.solutions.dev', 'v1alpha1', 'drasisources')
@kopf.on.update('drasi.solutions.dev', 'v1alpha1', 'drasisources')
def apply_source(spec, name, namespace, **kwargs):
  manifest = spec.get("manifest")
  apply_drasi_manifest(manifest)
