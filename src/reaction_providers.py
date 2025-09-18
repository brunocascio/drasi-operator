from utils import apply_drasi_manifest
import kopf
import subprocess
  
@kopf.on.delete('drasi.solutions.dev', 'v1alpha1', 'drasireactionproviders')
def delete_reaction_provider(spec, name, namespace, **kwargs):
  drasi_manifest_name = spec.get("manifest").get("name")
  subprocess.run(["drasi", "delete", "reactionprovider", drasi_manifest_name], capture_output=True, text=True, check=True)

@kopf.on.create('drasi.solutions.dev', 'v1alpha1', 'drasireactionproviders')
@kopf.on.resume('drasi.solutions.dev', 'v1alpha1', 'drasireactionproviders')
@kopf.on.update('drasi.solutions.dev', 'v1alpha1', 'drasireactionproviders')
def apply_reaction_provider(spec, name, namespace, **kwargs):
  manifest = spec.get("manifest")
  apply_drasi_manifest(manifest)
