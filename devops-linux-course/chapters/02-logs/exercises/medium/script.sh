#!/bin/bash
tail -f /var/log/auth.log | grep --line-buffered "Failed password"