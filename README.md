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

## Keeping it up to date

The Check upstream workflow runs every Monday and fails when upstream has
changes that the branches this copy is built from lack. When it does, or when a
Home Assistant beta is out:

1. In pyAirthings, rebase the branches that are not merged upstream on
   `upstream/main`, rebuild `home-assistant` by merging them into `main`, and push.
2. In the core checkout, rebase `airthings-rate-limit-backoff` on `upstream/dev`,
   run the Airthings tests, and push.
3. Run `./sync.sh` here, commit and push.
4. Update the integration in HACS and restart Home Assistant.
