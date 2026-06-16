# safe/restore boot project files

these two little helper script are used for copying and restoring boot project data from codesys projects into the git-repo from codesys.

## how to use

copy these two scripts into you project folder:
``` C
./yourProject/
    └─ yourProject.project
    └─ yourBootFile.bootinfo
    └─ yourBootFile.bootinfo_guids
    └─ yourBootFile.compileinfo
    ├─ codesysFolder/
        └─ readme.md
        └─ .gitignore
        └─ restore-boot.ps1
        └─ safe-boot.ps1
        └─ project/
        └─ .boot/
```    

## safe boot project files

before commiting in codesys, just run the script `safe-boot.ps1`
This script will copy the bootproject files (`*.bootinfo`, `*.bootinfo_guids`, `*.compileinfo`) into the folder `./yourProject/codesysFolder/.boot/*`. There the bootproject files are within the git-commit.

If the `.boot` folder does not exist, this folder will be created.

## restore boot project files

after cloning the codesys repository, just run the script `restore-boot.ps1`
This script will copy the bootproject files from the repo (`./.boot/*`) into the top folder, where codesys will look for the bootproject files.
