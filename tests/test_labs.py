import unittest,json,subprocess,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
class LabSmokeTests(unittest.TestCase):
 @classmethod
 def setUpClass(cls):
  subprocess.run([sys.executable,str(ROOT/'labtools/generate_casefiles.py')],check=True,cwd=ROOT)
 def run_lab(self,script,*args):
  p=subprocess.run([sys.executable,str(ROOT/'labtools'/script),*args],cwd=ROOT,check=True,capture_output=True,text=True)
  return p.stdout
 def test_casefiles_and_hash(self):
  self.assertTrue((ROOT/'casefiles/training_manifest.json').exists()); self.assertIn('PASSED',self.run_lab('provenance_check.py'))
 def test_image(self):
  self.run_lab('image_triage.py');m=json.loads((ROOT/'results/image/image_metrics.json').read_text());self.assertGreater(m['mean_absolute_pixel_difference_0_255'],0)
 def test_audio(self):
  self.run_lab('audio_triage.py');m=json.loads((ROOT/'results/audio_metrics.json').read_text());self.assertGreater(m['largest_difference_window']['rms_reference_difference'],.01)
 def test_validation_metrics(self):
  self.run_lab('validation_metrics.py');m=json.loads((ROOT/'results/validation_metrics.json').read_text());self.assertEqual(m['sample_count'],12);self.assertGreater(m['false_positive'],0);self.assertGreater(m['false_negative'],0)
 def test_video_if_available(self):
  if not (ROOT/'casefiles/video_temporal_edit.mp4').exists():self.skipTest('ffmpeg not installed')
  self.run_lab('video_triage.py');m=json.loads((ROOT/'results/video_metrics.json').read_text());self.assertGreater(m['different_corresponding_frames'],0)
if __name__=='__main__':unittest.main()
