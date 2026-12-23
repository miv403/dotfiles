#!/usr/bin/env python
import os
import tinytuya

d = tinytuya.BulbDevice(
    os.environ["AMPUL_DEVICE_ID"],
    os.environ["AMPUL_IP"],
    os.environ["AMPUL_LOCAL_KEY"],
    version=float(os.environ.get("AMPUL_VERSION", "3.5")),
)
d.set_socketPersistent(False)
d.set_value(21, "colour")
