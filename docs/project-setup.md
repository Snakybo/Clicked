---
displayName: Project Setup
tags:
  - getting-started
---
## Clone the repository
> [!CAUTION]
> It’s not recommended to clone the repository inside of your World of Warcraft directory. See below for instructions on how to make the addon load in WoW.

First of all, clone the GitHub repository (`https://github.com/Snakybo/Clicked.git`) using any Git client. Alternatively, if you do not want to install a Git client, you can clone directly from your terminal:

```bash
git clone https://github.com/Snakybo/Clicked.git
```

## Set up libraries
The Clicked repository does not ship with any libraries included. The easiest way to get started with this is by downloading a [recent release](https://github.com/Snakybo/Clicked/releases/latest) and extracting the `Clicked/Libs` directory into the `Clicked/Libs` directory in your cloned repository.

The structure of your repository should look roughly as follows:

```
Clicked
  Clicked
    Libs
      AceAddon-3.0
      ...
  ClickedMedia
```

### List of libraries
* [AceAddon-3.0](https://www.wowace.com/projects/ace3)
* [AceComm-3.0](https://www.wowace.com/projects/ace3)
* [AceConfig-3.0](https://www.wowace.com/projects/ace3)
* [AceConsole-3.0](https://www.wowace.com/projects/ace3)
* [AceDB-3.0](https://www.wowace.com/projects/ace3)
* [AceDBOptions-3.0](https://www.wowace.com/projects/ace3)
* [AceEvent-3.0](https://www.wowace.com/projects/ace3)
* [AceGUI-3.0](https://www.wowace.com/projects/ace3)
* [AceLocale-3.0](https://www.wowace.com/projects/ace3)
* [CallbackHandler-1.0](https://www.wowace.com/projects/callbackhandler)
* [LibDataBroker-1.1](https://www.wowace.com/projects/libdatabroker-1-1)
* [LibDBIcon-1.0](https://www.wowace.com/projects/libdbicon-1-0)
* [LibLog](https://github.com/Snakybo/LibLog)
* [LibChroMacro](https://github.com/Snakybo/LibChroMacro)
* [LibSharedMedia-3.0](https://www.wowace.com/projects/libsharedmedia-3-0)
* [LibStub](https://www.wowace.com/projects/libstub)
* [LibTalentTome](https://github.com/Snakybo/LibTalentTome)
* [LibStanceDance](https://github.com/Snakybo/LibStanceDance)
* [TaintLess](https://www.townlong-yak.com/addons/taintless)

## Loading in WoW
Clicked consists out of two separate addons shipped in this repository. `Clicked`, which is the main addon, and `ClickedMedia`, which contains a giant database for the icon picker.

In order to install them in WoW, you need to set up symbolic links into your `Interface/Addons` directory, just like any other addon you install. Below are a commands you can adjust and use in order to do this.

**Windows**
```cmd
mklink /d "C:\Path\To\WoW\_retail_\Interface\AddOns\Clicked" "C:\Path\To\Repo\Clicked"
```

**Linux**
```bash
ln -s '~/Path/To/Repo/Clicked' '~/Path/To/WoW/_retail_/Interface/AddOns/'

# or on Wine
ln -s '~/Path/To/Repo/Clicked' '~/Path/To/WoW/drive_c/Program Files (x86)/World of Warcraft/_retail_/Interface/AddOns/'
```

Repeat the same command for the `ClickedMedia` directory.

## A code editor
Using Visual Studio Code is recommended, but only because it’s the only one I use and have experience with. It’s likely perfectly fine to use whatever IDE you prefer.

### Plugins
The codebase heavily relies on annotations provided by the excellent [wowlua-ls](https://tradeskillmaster.github.io/wowlua-ls/) language server.

When using Visual Studio Code, the required plugins will automatically be recommended so simply install them and everything should work.

**Visual Studio Code**
* [wowlua-ls](https://marketplace.visualstudio.com/items?itemName=TradeSkillMaster.wowlua-ls)

> [!NOTE]
> The wowlua-ls plugin is available for a multitude of IDEs, so be sure to check out their [getting started](https://tradeskillmaster.github.io/wowlua-ls/guide/getting-started.html) guide if not using Visual Studio Code.
