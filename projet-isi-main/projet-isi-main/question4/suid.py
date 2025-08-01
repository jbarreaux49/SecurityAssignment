import os

print("EUID =", os.geteuid(),
      "EGID = ", os.getegid(),
      "RUID = ", os.getuid(),
      "RGID = ", os.getgid())


