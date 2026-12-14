# Consent Banner (DE / EN / HU)

Cookie consent banner with Google Consent Mode v2, as a Google Tag Manager custom template.
Based on [DataCrew CMP](https://github.com/DataCrew-Agency/datacrew-cmp) (MIT).

## Install

1. In GTM: Templates > Tag Templates > New > ⋮ > Import > `template.tpl` > Save.
2. Create a tag from the template. The script URL is already filled in.
3. Choose the fallback language, colour and privacy policy URLs.
4. Trigger: **Consent Initialization - All Pages**.

The language comes from `<html lang>`, then from a `/de/`, `/en/` or `/hu/` URL prefix.
Do not run it next to another cookie banner.
