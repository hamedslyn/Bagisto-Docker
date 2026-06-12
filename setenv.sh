#!/usr/bin/env bash

name=$(whoami)

grep -v '^#' .configs/.env.setup
export $(grep -v '^#' .configs/.env.setup | xargs)


