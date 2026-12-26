import json
import pathlib

data = json.loads(pathlib.Path('progress.json').read_text(encoding="utf-8"))

def test_statuses_are_allowed():
    allowed = {"done", "in-progress", "planned"}
    for proj in data['projects']:
        assert proj['status'] in allowed

def test_numbers_are_unique():
    numbers = [p["number"] for p in data["projects"]]
    assert len(numbers) == len(set(numbers))

def test_goal_is_100():
    assert data['goal'] == 100


