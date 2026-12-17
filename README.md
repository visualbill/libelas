# libelas vcpkg registry

This repository is a [vcpkg git registry](https://learn.microsoft.com/vcpkg/users/registries). It publishes the `libelas` port. It is not the upstream LIBELAS source tree.

| | |
| --- | --- |
| Port | `libelas` |
| Version | `2015-06-30` |
| Baseline commit | `6f0f9c4ffcacb47c15540831ab705cbc88fcb90c` |
| Upstream | [LIBELAS](https://www.cvlibs.net/software/libelas/) |
| Source fetched by the port | [kou1okada/libelas](https://github.com/kou1okada/libelas) `862ee4ef30a070753e9b92965855562a4482da05` |

## Upstream project

[LIBELAS](https://www.cvlibs.net/software/libelas/) (Library for Efficient Large-scale Stereo Matching) is a C++ library, with MATLAB wrappers, for disparity maps from rectified grayscale stereo pairs. Andreas Geiger describes it as robust to moderate illumination changes and suited to robotics with high-resolution images. The matching method is from Geiger, Roser, and Urtasun, “Efficient Large-Scale Stereo Matching,” Asian Conference on Computer Vision, 2010.

The upstream changelog’s last entry is 30 June 2015. That date is the port version. Upstream publishes the code under the GNU General Public License. Building the C++ library needs CMake. MATLAB is required only for the MATLAB wrappers.

## This port

The port downloads the kou1okada fork of LIBELAS at the commit above and replaces the upstream demo-only build with a CMake build that installs the `elas` library and the `elas::elas` CMake target. `elas.h` is installed. On MSVC the port includes `<stdint.h>` instead of redefining the fixed-width integer types, and it exports symbols from the shared library. The MATLAB wrappers are not built.

LIBELAS is GPL-licensed. Link it only from projects that can accept that license. In vcpkg-mrcal it is an optional stereo matcher and is not part of the default library link.

## Use this registry

Add the registry in `vcpkg-configuration.json`. Replace `YOUR_VCPKG_BASELINE` with the commit of the vcpkg tree you use (`git -C <vcpkg-root> rev-parse HEAD`).

```json
{
  "default-registry": {
    "kind": "builtin",
    "baseline": "YOUR_VCPKG_BASELINE"
  },
  "registries": [
    {
      "kind": "git",
      "repository": "https://github.com/visualbill/libelas",
      "baseline": "6f0f9c4ffcacb47c15540831ab705cbc88fcb90c",
      "packages": ["libelas"]
    }
  ]
}
```

Install it with:

```text
vcpkg install libelas
```

A CMake consumer then uses:

```cmake
find_package(elas CONFIG REQUIRED)
target_link_libraries(your_target PRIVATE elas::elas)
```

From a checkout of this registry, the same port can be installed as an overlay:

```text
vcpkg install libelas --overlay-ports=ports
```

## Update the baseline

After a change to `ports/libelas`, commit the port, record `git rev-parse HEAD:ports/libelas` in `versions/l-/libelas.json`, update `versions/baseline.json`, and commit the version database. Consumers then set `baseline` to the new registry commit (`git rev-parse HEAD`).

## License

Upstream LIBELAS is published under the GNU General Public License. See the [LIBELAS page](https://www.cvlibs.net/software/libelas/). The port manifest records `GPL-3.0-or-later`. The port installs the upstream `README.TXT` as the package copyright file when that file is present in the downloaded source.
