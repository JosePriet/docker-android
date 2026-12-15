import copy
import json
from pathlib import Path
import sys
import unittest
sys.path.insert(0, str(Path(__file__).resolve().parent))
import econ_sim
import export_catalog


class Pace(unittest.TestCase):
    data = json.loads(export_catalog.CATALOG.read_text())

    def test_drift(self):
        for key in ('level', 'price'):
            for ship in ('policeShip', 'hullThrone', 'hullMantis'):
                data = copy.deepcopy(self.data)
                data['ships'][ship][key] += 1
                with self.assertRaisesRegex(SystemExit, 'catalog drift.*' + ship):
                    export_catalog.check(data)

    def test_routes(self):
        for coop in (False, True):
            base = econ_sim.simulate(self.data, coop, False)
            reward = econ_sim.simulate(self.data, coop, True)
            self.assertEqual([h['level'] for h in base], [12, 20, 32])
            self.assertLess(reward[-1]['fitted'], base[-1]['fitted'])
            self.assertEqual(reward[-1]['buy'], base[-1]['buy'])
            self.assertLess(reward[-1]['full'], base[-1]['full'])
        self.assertLess(base[-1]['buy'], econ_sim.simulate(self.data)[-1]['buy'])

    def test_bottlenecks(self):
        data = copy.deepcopy(self.data)
        for h in data['ships'].values():
            if h['cls'] == 'Titan':
                h['price'] *= 4
        expensive = econ_sim.simulate(data)[-1]
        self.assertGreater(expensive['buy'], expensive['unlock'])
        data['parts'] *= 20
        self.assertGreater(econ_sim.simulate(data)[-1]['full'], expensive['full'])


if __name__ == '__main__':
    unittest.main()
