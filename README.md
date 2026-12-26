# DataLink Overlay

A DCS World mod that adds a configurable datalink for Flanker aircraft cockpits.

## Description

DataLink Overlay is a cockpit modification that displays a customizable overlay positioned over the centre display in supported aircraft. The overlay provides enhanced datalink information presentation directly in your cockpit view.

### Features

- Scripted EWR as data source
- Radar Export based on sensor exports (this is controlled by the server, server admins can disable)
- Seamless integration with DCS World cockpit systems

### Supported Aircraft

- **Su-27 Flanker-B**
- **Su-33 Flanker-D**
- **J-11A**

### Technical information

Technical users and server owners, please read [Data Link Design](https://github.com/okopanja/DataLink/tree/main/Documentation/Design#data-link-design).

## Installation

### Requirements

- DCS World (Stable or Open Beta)
- One or more of the supported aircraft modules

### Verify the download (optional)

Releases newer than v1.1.4 carry a build provenance attestation, which shows that the zip file was built by this repository's release workflow. To check it, install the [GitHub CLI](https://cli.github.com/), sign in with `gh auth login`, and run the following, replacing `<version>` in both places (for example `1.2.0`):

```
gh attestation verify DataLink-<version>.zip --repo okopanja/DataLink --signer-workflow okopanja/DataLink/.github/workflows/release.yml --source-ref refs/tags/v<version>
```

### Installation Steps

1. **Locate your DCS Saved Games folder:**
   - Default location: `%USERPROFILE%\Saved Games\DCS\`

2. **Unpack mod files:**
   - Once you open the zip file, copy the DataLink subfolder to
     ```
     %USERPROFILE%\Saved Games\DCS\Mods\tech\
     ```
3. **Finish installation:**
   - Launch DCS World.
   - After main screen is displayed you should be able to find DataLink icon.
   - In addition inside Options -> Special -> DataLink, configuration options will be present.

## De-installation

To remove the DataLink Overlay mod:

1. **Navigate to your DCS Mods folder:**
   ```
   %USERPROFILE%\Saved Games\DCS\Mods\tech\
   ```

2. **Delete the DataLink folder:**
   - Delete the entire `DataLink` folder and all its contents
     
3. **Navigate to your DCS Scripts folder:**
   ```
   %USERPROFILE%\Saved Games\DCS\Scripts\Hooks
   ```

4. **Delete the hook file:**
   - Delete the 'DataLink.lua' (note: if you disabled the DataLink beforehand, the fill will not be present).

5. **Verify removal:**
   - Launch DCS World
   - DataLink icon will not be present on main screen and also not in Options -> Special.

## Frequently asked question

1. Does this mod break IC (Integrity Check)?

No

2. Is this MOD a cheat?

No, it was not designed to be a cheat, however you should respect the rules of the server you connect to. If you get asked not to use this MOD, do not use it.
In order to make sure you do not get into trouble I decided to reach the owners of the popular servers in order to obtain either explicit permission or prohibition for the mod.
Please watch for updates. If any of you is server owner please contact me for any technical clarifications.
| Server  | Status | Enforcement |
| ------------- | ------------- | ------------- |
| SPS Contention (any ERA) | Strictly prohibited  | Server actively probes the connected clients. You will get banned if they detect the mod. I strongly encourage you to avoid using ANY modes on this server. In the next release support for this server will be removed. |
| ...  | ...  | ...  |
| ...  | ...  | ...  |
| ...  | ...  | ...  |

Server owners are kindly asked to read additional information provided [here](Documentation/ServerOwnersInstructions/README.md). 


3. How are information on aircrafts retrieved?

MOD supports implementation of different Contact Sources. Per default it is supplied with Scripted EWR Contact Source, which relies on information the server owners are willing to broadcast.
Support for the Figher-To-Figher DL over the NATS protocol has been added as of v1.0.1.
Please note that on explicit wish DCS server side controlled data source can be added (this way each server may decide on their own if they want to support the mod).
However in future additional data sources will be added.

4. Do I need DCS FC3/FC4 modules?

Yes it works only as addon on for existing Flanker modules.

## Developer

Created by: **okopanja**  
GitHub: [https://github.com/okopanja](https://github.com/okopanja)

## Contributing

Contributions, bug reports, and feature requests are welcome! Please visit the GitHub repository for more information.

## Licensing

The code in this repository is covered with GPLv3 license as described in [LICENSE](LICENSE) except for cases specified in [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md).

---

*This mod is not affiliated with or endorsed by Eagle Dynamics or any aircraft manufacturers.*
