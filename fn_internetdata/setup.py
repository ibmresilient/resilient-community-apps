#!/usr/bin/env python
# -*- coding: utf-8 -*-
# Copyright (c) 2026 Mslm Dev. Licensed under the MIT License.
# Generated with resilient-sdk v51.0.9.2

from setuptools import setup, find_packages
import glob
import ntpath


def get_module_name(module_path):
    """
    Return the module name of the module path
    """
    return ntpath.split(module_path)[1].split(".")[0]


def snake_to_camel(word):
    """
    Convert a word from snake_case to CamelCase
    """
    return ''.join(x.capitalize() or '_' for x in word.split('_'))


setup(
    name="fn_internetdata",
    display_name="InternetData",
    version="1.0.0",
    license="MIT",
    author="InternetData",
    author_email="support@internetdata.io",
    url="https://internetdata.io",
    description="Enrich IP Address artifacts with InternetData: location, network, company, abuse contact and anonymity flags",
    long_description="""Looks up an IP address with InternetData and writes the answer as a note on the incident. \\
The answer covers:
<br>- where the address is, to the city, and the venue its network serves
<br>- the network and ASN announcing it, and the company that uses it
<br>- its abuse contact
<br>- whether it is a VPN, a residential, datacenter, ISP, mobile or public proxy, a Tor node, a privacy relay or hosting""",
    install_requires=[
        "resilient-circuits>=51.0.7.2.0"
    ],
    python_requires='>=3.6',
    packages=find_packages(),
    include_package_data=True,
    platforms="any",
    classifiers=[
        "Programming Language :: Python",
    ],
    entry_points={
        "resilient.circuits.components": [
            # When setup.py is executed, loop through the .py files in the components directory and create the entry points.
            "{}FunctionComponent = fn_internetdata.components.{}:FunctionComponent".format(snake_to_camel(get_module_name(filename)), get_module_name(filename)) for filename in glob.glob("./fn_internetdata/components/[a-zA-Z]*.py")
        ]
        ,
        "resilient.circuits.configsection": ["gen_config = fn_internetdata.util.config:config_section_data"],
        "resilient.circuits.customize": ["customize = fn_internetdata.util.customize:customization_data"],
        "resilient.circuits.selftest": ["selftest = fn_internetdata.util.selftest:selftest_function"]
    }
)
