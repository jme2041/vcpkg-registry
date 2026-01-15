# vcpkg-repository

Jeff Engelmann's custom `vcpkg` registry.

Consumers can use this repository by including it in their
`vcpkg-configuration.json` file. The below example instructs `vcpkg` to search
for package `maggie` in this custom registry. Replace `"000..."` with the
desired baselines for the default `vcpkg` registry and this custom registry.

```json
{
  "default-registry": {
    "kind": "git",
    "baseline": "000...",
    "repository": "https://github.com/microsoft/vcpkg",
    "reference": "2025.12.12"
  },
  "registries": [
    {
      "kind": "git",
      "repository": "https://github.com/jme2041/vcpkg-registry",
      "reference": "main",
      "baseline": "000...",
      "packages": [
        "maggie"
      ]
    }
  ]
}
```

# License

This `vcpkg` repository is released under the MIT License. For details,
see [LICENSE.txt](LICENSE.txt).

Packages distributed by this repository have their own licenses.
