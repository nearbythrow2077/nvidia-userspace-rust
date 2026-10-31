"""Comparison math and refusal rules: synthetic inputs, no GPU required."""
import copy
import importlib.util
import math
from pathlib import Path
import sys
import unittest

sys.dont_write_bytecode = True
spec = importlib.util.spec_from_file_location('benchmark_userspace', Path(__file__).resolve().parents[1] / 'tools/benchmark_userspace.py')
bench = importlib.util.module_from_spec(spec)
spec.loader.exec_module(bench)


def report(samples):
    return {'protocol': bench.PROTOCOL, 'schema_version': 1, 'label': 'fixture',
            'config': {'samples': 3, 'sample_ms': 10},
            'harness': {'source_sha256': 'source', 'header_sha256': 'header', 'binary_sha256': 'binary'},
            'identity': {'uuid': 'gpu', 'pci_bus_id': 'pci', 'gpu_count': 1, 'gpu_index': 0, 'driver_version': 'driver'},
            'host': {'architecture': 'amd64', 'cpu_model': 'cpu', 'cpu_affinity': [0], 'kernel': 'kernel',
                     'cpu_governor': 'performance', 'os_release': 'os', 'on_ac_power_observation': {}},
            'library_path': '/fixture/library.so', 'library_sha256': 'sha',
            'benchmarks': [{'name': 'query', 'unit': 'ns/call', 'result': 'same', 'iterations_per_sample': 100,
                            'samples_ns_per_operation': samples,
                            'statistics': {'median': -999}}]}


class ComparisonTests(unittest.TestCase):
    def test_recomputes_correct_ratio_and_latency_direction(self):
        result = bench.compare_reports(report([99, 100, 101]), report([49, 50, 51]))
        row = result['comparisons'][0]
        self.assertTrue(row['comparable'])
        self.assertEqual(row['speedup'], 2)
        self.assertEqual(row['latency_change_percent'], -50)
        self.assertEqual(row['before_mad'], 1)

    def test_identical_library_is_explicit(self):
        result = bench.compare_reports(report([99, 100, 101]), report([99, 100, 101]))
        self.assertTrue(any('SAME library' in note for note in result['warnings']))

    def test_hardware_settings_harness_block_ratios(self):
        mutations = [('config', 'sample_ms', 20), ('harness', 'binary_sha256', 'different'),
                     ('identity', 'uuid', 'different'), ('host', 'cpu_affinity', [1])]
        for section, key, value in mutations:
            with self.subTest(section=section, key=key):
                a = report([99, 100, 101]); b = copy.deepcopy(a); b[section][key] = value
                result = bench.compare_reports(a, b)
                self.assertTrue(result['blockers'])
                self.assertFalse(result['comparisons'][0]['comparable'])
                self.assertNotIn('speedup', result['comparisons'][0])

    def test_wrong_output_never_receives_speedup(self):
        a = report([99, 100, 101]); b = report([1, 2, 3]); b['benchmarks'][0]['result'] = 'wrong'
        row = bench.compare_reports(a, b)['comparisons'][0]
        self.assertFalse(row['comparable'])
        self.assertNotIn('speedup', row)

    def test_missing_case_is_not_comparable(self):
        a = report([99, 100, 101]); b = report([99, 100, 101]); b['benchmarks'][0]['name'] = 'other'
        self.assertTrue(all(not row['comparable'] for row in bench.compare_reports(a, b)['comparisons']))

    def test_corrupt_samples_protocol_and_counts_are_rejected(self):
        for values in [[0, 1, 2], [1, math.nan, 2], [1, math.inf, 2], [1, -1, 2]]:
            with self.subTest(values=values):
                with self.assertRaises(ValueError):
                    bench.compare_reports(report(values), report([99, 100, 101]))
        a = report([99, 100, 101]); b = copy.deepcopy(a); b['protocol'] = 'other'
        with self.assertRaises(ValueError): bench.compare_reports(a, b)
        b = report([1, 2])
        with self.assertRaises(ValueError): bench.compare_reports(a, b)


if __name__ == '__main__':
    unittest.main()
