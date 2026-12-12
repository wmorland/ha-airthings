# ha-airthings

A copy of the Home Assistant Airthings integration from a branch of
[wmorland/home-assistant_core](https://github.com/wmorland/home-assistant_core),
installed as a custom integration so it overrides the built-in one.

`custom_components/airthings` is generated: run `./sync.sh` to update it, do not
edit it. Apart from `translations/en.json`, which core generates, it differs from
the core branch only in `manifest.json`: its `requirements`, and the `version` and
`issue_tracker` that HACS requires.

Install it by adding this repository to HACS as a custom repository of type
Integration.
