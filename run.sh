#!/usr/bin/env bash

# A simple tool to bulk create users for each MMD members through the WP CLI

# Determine WP-CLI invocation depending on environment
if [ "${IS_DDEV_PROJECT:-}" = "true" ]; then
	WP_CMD="wp"
elif command -v ddev >/dev/null 2>&1 && ddev describe >/dev/null 2>&1; then
	WP_CMD="ddev wp"
elif command -v wp >/dev/null 2>&1; then
	WP_CMD="wp"
else
	echo -e "\033[0;31mError: Neither DDEV nor local WP-CLI is available.\033[0m"
	exit 1
fi

if ! $WP_CMD core is-installed > /dev/null 2>&1; then
	echo -e "\033[0;31mError: WordPress is not installed or unreachable via '$WP_CMD'.\033[0m"
	exit 1
fi

plugins=(
	"wp-rocket"
	"breeze"
	"auto-block-recovery"
	"notifier-to-slack"
	"wp-saml-auth"
	"shortpixel-image-optimiser"
	"object-cache-pro"
	"imagify"
	"imagify-bulk-optimizations-cron"
	"wordfence"
	"trusona",
	"malcare-security"
)

# Execute
$WP_CMD plugin deactivate $(printf " %s" "${plugins[@]}")

echo ""
echo "Done"
echo ""