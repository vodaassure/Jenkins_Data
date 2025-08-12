#!/bin/bash

host=db_host
passwd=1234
date=$(date +'%y-%m-%d_%H-%M-%S')


mysqldump -u root - h $host -p$passwd testdb > /tmp/db-$date.sql

aws s3 cp /tmp/db-$date.sql s3://mybuck2204/db-$date.sql 

