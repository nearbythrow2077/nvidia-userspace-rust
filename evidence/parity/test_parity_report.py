"""Gap accounting must never imply parity from names, aliases or architectures."""
import copy
import importlib.util
from pathlib import Path
import sys
import unittest

sys.dont_write_bytecode = True
spec = importlib.util.spec_from_file_location('parity_report', Path(__file__).resolve().parents[2] / 'tools/parity_report.py')
parity = importlib.util.module_from_spec(spec)
spec.loader.exec_module(parity)


def symbol(name, kind='STT_FUNC', address=16):
    return {'name': name, 'kind': kind, 'address': address, 'section_index': 1}


def inputs():
    libraries = []
    for bits in [64, 32]:
        libraries.append({'path': f'/abi{bits}/libnvidia-tls.so.595.99.02', 'sha256': 'digest',
                          'elf_class': bits, 'machine': 'EM_X86_64' if bits == 64 else 'EM_386',
                          'soname': 'libnvidia-tls.so.1',
                          'exports': [symbol('a'), symbol('alias'), symbol('state', 'STT_OBJECT', 32),
                                      symbol('tls', 'STT_TLS', 0)]})
    manifest = {'target_release': '595.99.02', 'native_export_count': 1,
                'extra_project_specific_exports': ['custom'],
                'reconstructed': [{'name': 'a', 'original_path': libraries[0]['path'],
                                   'original_sha256': 'digest', 'source': 'src/tls.rs',
                                   'coverage': 'scoped only', 'evidence': 'evidence/tls/'}]}
    return {'libraries': libraries}, manifest


class ParityAccounting(unittest.TestCase):
    def test_alias_and_i386_name_do_not_inherit_implementation(self):
        inventory, manifest = inputs()
        report = parity.build_report(inventory, manifest)
        self.assertEqual(report['totals']['export_entries'], 8)
        self.assertEqual(report['totals']['function_entries'], 4)
        self.assertEqual(report['totals']['data_or_other_entries'], 4)
        self.assertEqual(report['totals']['scoped_reconstruction_entries'], 1)
        self.assertEqual(report['totals']['unimplemented_entries'], 7)
        self.assertEqual(report['libraries'][0]['unimplemented_exports_by_kind']['STT_FUNC'],
                         [{'name': 'alias', 'inventory_export_index': 1}])
        self.assertEqual(len(report['libraries'][1]['unimplemented_exports_by_kind']['STT_FUNC']), 2)
        self.assertEqual(report['libraries'][0]['same_address_groups'][0]['exports'],
                         [{'name': 'a', 'inventory_export_index': 0}, {'name': 'alias', 'inventory_export_index': 1}])

    def test_duplicate_export_names_retain_separate_indices(self):
        inventory, manifest = inputs()
        inventory['libraries'][1]['exports'].append(symbol('a', address=20))
        report = parity.build_report(inventory, manifest)
        entries = report['libraries'][1]['unimplemented_exports_by_kind']['STT_FUNC']
        self.assertEqual([e['inventory_export_index'] for e in entries if e['name'] == 'a'], [0, 4])

    def test_wrong_original_digest_is_rejected(self):
        inventory, manifest = inputs()
        manifest['reconstructed'][0]['original_sha256'] = 'different'
        with self.assertRaisesRegex(ValueError, 'digest mismatch'):
            parity.build_report(inventory, manifest)

    def test_other_64_bit_machine_cannot_inherit_amd64_implementation(self):
        inventory, manifest = inputs()
        inventory['libraries'][0]['machine'] = 'EM_AARCH64'
        with self.assertRaisesRegex(ValueError, 'absent'):
            parity.build_report(inventory, manifest)

    def test_unmatched_or_duplicate_manifest_is_rejected(self):
        inventory, manifest = inputs()
        manifest['reconstructed'][0]['name'] = 'absent'
        with self.assertRaisesRegex(ValueError, 'absent'):
            parity.build_report(inventory, manifest)
        inventory, manifest = inputs()
        manifest['reconstructed'].append(copy.deepcopy(manifest['reconstructed'][0]))
        with self.assertRaisesRegex(ValueError, 'duplicate'):
            parity.build_report(inventory, manifest)

    def test_report_is_deterministic_and_never_claims_full_parity(self):
        inventory, manifest = inputs()
        a = parity.build_report(inventory, manifest)
        b = parity.build_report(copy.deepcopy(inventory), copy.deepcopy(manifest))
        self.assertEqual(a, b)
        self.assertTrue(all(row['full_behavioral_parity'] == 'unproved' for row in a['libraries']))
        self.assertNotIn('percentage', a)
        self.assertIn('not a completion percentage', parity.markdown(a))

    def test_legacy_manifest_does_not_make_transport_or_telemetry_absence_claims(self):
        inventory, manifest = inputs()
        report = parity.build_report(inventory, manifest)
        self.assertFalse(report['implementation_scope']['rm_backend_source_referenced'])
        self.assertEqual(report['implementation_scope']['memory_api_entries'], [])
        text = parity.markdown(report)
        self.assertNotIn('only version/card-info', text)
        self.assertNotIn('no runtime telemetry or setters', text)
        self.assertIn('No framebuffer/BAR1 memory API entries are admitted', text)

    def test_memory_and_rm_scope_follow_manifest_sources_and_evidence(self):
        inventory, manifest = inputs()
        manifest['validation'] = 'validation/rm-backed-final/summary.json'
        manifest['remaining'] = ['full NVML initialization and recovery', 'thermal queries']
        for name in ['nvmlDeviceGetMemoryInfo', 'nvmlDeviceGetMemoryInfo_v2', 'nvmlDeviceGetBAR1MemoryInfo']:
            inventory['libraries'][0]['exports'].append(symbol(name))
            manifest['reconstructed'].append({'name': name, 'original_path': inventory['libraries'][0]['path'],
                                             'original_sha256': 'digest', 'source': 'src/nvml_memory.rs',
                                             'body_source': 'src/rm_backend.rs',
                                             'evidence': 'evidence/rm-memory/', 'coverage': 'scoped live memory'})
        manifest['native_export_count'] = len(manifest['reconstructed'])
        report = parity.build_report(inventory, manifest)
        scope = report['implementation_scope']
        self.assertTrue(scope['rm_backend_source_referenced'])
        self.assertEqual(len(scope['memory_api_entries']), 3)
        self.assertFalse(scope['temperature_api_admitted'])
        text = parity.markdown(report)
        self.assertIn('src/rm_backend.rs', text)
        self.assertIn('validation/rm-backed-final/summary.json', text)
        self.assertIn('nvmlDeviceGetBAR1MemoryInfo', text)
        self.assertIn('full NVML initialization and recovery', text)
        self.assertIn('full thermal', text)
        self.assertNotIn('no runtime telemetry or setters', text)


if __name__ == '__main__':
    unittest.main()
