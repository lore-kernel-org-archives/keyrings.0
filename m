Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548555;
	b=ZiwCF03gz/1FxdqY470YdW/3Lbj6RnOcXulfY3a1NiMl2JLrs9EfsZnJgg/ASdiHYxaw
	 ZQyGokBcGAXXJd5fJVXYK3P8NG6Xg3iwCEjVLdghUx1JtBpw1rOcsaUhWUgGvWBL1l/8G
	 qfKIoC9t8976joxUzza7AaViNB/31YHRm2UssETsQ+WQ7ejn54pr0yu6juiDzIm5mAI08
	 iL2GgMmE4grwDtx24362BhSzoC8nJa5Bdkq2OWtQshSF8tqNvNDWqZ0ZNSHGGHQcZmx9t
	 6wbklJ4Lcq2ujbknOEy0p7fPB6Ikc+LMQetBWF3Kab03Yb3OaTKagt/XB+4tQucTzsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EfiI/dN/0XfkqLfYt7Yb3wNtbKeCcJuW/KaopwsBE64=;
	b=S6/MpLiDe0W1bStm5QT3VszBrF/cu/m6KaEK6JXkJExw0e/DZIEzGdP6jD2XuzXgh4uy
	 nVMDpLIBmLvhWIeuQGpaT7DUo0ngegH5coMomBfKiiWRfOkhiwWG8twwqwCuwhfd2CzYx
	 B0XU1nUi5b55FHeLzqZCK99uoDJgBPCShikdlSUbNJJC3HQ/QORoLGv+c2VEEjHQc3Qor
	 jm97ByfRFgiKbJGnNIKTqZ6uQf1PB0TZWFd5vzzGsjafe/TPUr0aQYhGRwYWhKo2rEPXc
	 O/TiR1a6Uma8xciF/Q45q4vQZbdI9OOaIDHxgRlrK+Lod9aDFhiKb/I6cn1Hu6Go3GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4ObuiuH;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1350606A68D
	for <keyrings@vger.kernel.org>; Tue, 29 Dec 2026 12:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1350606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4ObuiuH
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efdb556955so3367887f8f.3
        for <keyrings@vger.kernel.org>; Tue, 29 Dec 2026 04:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548552; x=1799153352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfiI/dN/0XfkqLfYt7Yb3wNtbKeCcJuW/KaopwsBE64=;
        b=S4ObuiuHEAfGH2nbB2WFGs1TkNYR/hN1FA4B6OUGfksCizHiQpyhkMhlAlewulsWVN
         E6R+sIbqMBiIFNI3PISzQc1bX5w19pkL/GbayPpRwJGma3Wv94/b4ic3QqsIr1xf+HtT
         UbVuOKmRZTUu7WiS+ItlJH17TnEB+B6chIA8j6P6u/N5fS1btwYaEhQrazogwTEw20Vp
         z8ugLPZkUR0ZDxzvp0qH5L7hLpsdFRT/5qORV55/PxuLQFV+LiUInPNRy74jf2c5J09h
         sn89OlS1lWJrW6lSfFOXWOkunt6LOaetsKu2rOLJQKTX7Fvp3GPomNVLXeUPKNS9wUhU
         bRDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548552; x=1799153352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfiI/dN/0XfkqLfYt7Yb3wNtbKeCcJuW/KaopwsBE64=;
        b=Zp1nmOfJq3Co15/Rl0oSrCcDeOd0TQPKXzJMqoKCci1XRTszzgPBpvDB4pQSgo68nt
         CAVvc2wwCeBo5pRXAc5Bl/D5qtWHeDL1u/7wVvddZnxJNiMt8ogWPitvHiHVr7X2xDY/
         HOgw56i2agZS2yHUPem2bByz6WNO3AXLjc21LRz6AaX9q10nN16pqLFiRg8oqUoABo3Z
         8l5um267lX3gbujrFR0C8q0pxprnAltu4VL04+vStYCieoD6eVBshno9lA3BF915kyYv
         gwA17NVIyQI2uhoBLyfR7hvMyGb5ylEbGpBTGedbiJgFhieJs1k/NOMb21Gd4cJL4P9B
         McnA==
X-Gm-Message-State: AB4q+uHMWfHsffOaXXaJXm8BDzLzlJ3/E2vpFNcfYcHZa6NRfcGr5E0b
	G7Mi6MBeP2w+igQiuya/dTcPsNGr7+ogicFPytOIf6i7AK9qbpIYevBGOWXNsg==
X-Gm-Gg: AZFdTZcPa1fThkTt1Gooz0imjaMh5KUOPdWFVJ06aFBolOYkloxY068rnDQwQEuKiOh
	8VpXjGs80i7sGiBErioqkVg6b6zhM8a33wOENxh5gg6Qcvxzkk+P267pwoaZ0migjN68TAweaSP
	UfRhkc+wjCSO7KYMkPGx8PzHANCCec85DQya0Oo2PG8xrLk2dPUVfThuQoRPrOnit05NWD7sLBX
	5sRqZVA0PcWe3DCMS8pBD0/YdlOguhfzfawk0Lui8oIdvaFxtroaKbReaOPnG9VrPRRxFAABk6Y
	GIdqsBsbAADVI2+QebHrXIDKgxKVj6U9FTBxVUOpoGxdQRZskQByCEd6V10JIbel1ijifyMLU51
	1oxEZMkkFlujvmPKhPRIIQLVl0YRAmQ73kJYbkh76WujtYQTwLy/lWn+/AhyoF7WcWpsaec1hN2
	tozMkqkVGJInGE/wx2vEbWgqQ5Q4noC40w5JrWf0Q1oxsPqtP8gjFKv1kg8NlV/8llgzcK0x8PL
	IUDUKFOnLY97BwzCUnCtXRVjFNYmBFx738Y1kKugz5i0e0mLoWkmILNz4RXga6djE6kiX0PSJC8
	3oMN5CLlHIgyWv6dUUEziFO7CwH31E0AtgbmfM1QkjUWBA7fbAzDhVbr
X-Received: by 2002:a05:6000:2287:b0:4f1:5b83:6e21 with SMTP id ffacd0b85a97d-4f15b836ff8mr16226791f8f.2.1798548552147;
        Tue, 29 Dec 2026 04:49:12 -0800 (PST)
Received: from localhost ([2a01:4b00:d036:ae00:21cd:def0:a01d:d2aa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm64082912f8f.23.2026.12.29.04.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:49:11 -0800 (PST)
From: luca.boccassi@gmail.com
To: linux-kernel@vger.kernel.org
Cc: keyrings@vger.kernel.org,
	brauner@kernel.org,
	dm-devel@lists.linux.dev,
	Luca Boccassi <luca.boccassi@gmail.com>
Subject: [PATCH v2 2/2] selftests: update dm-verity keyring to account for mod unload
Date: Tue, 29 Dec 2026 12:47:58 +0000
Message-ID: <20261229124831.1309521-2-luca.boccassi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229124831.1309521-1-luca.boccassi@gmail.com>
References: <20261229124831.1309521-1-luca.boccassi@gmail.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Luca Boccassi <luca.boccassi@gmail.com>

Signed-off-by: Luca Boccassi <luca.boccassi@gmail.com>
---
 .../dm-verity/test-dm-verity-keyring.sh       | 130 ++++++++++--------
 1 file changed, 75 insertions(+), 55 deletions(-)

diff --git a/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh b/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh
index 792449d356cf5..f7fe996d9193a 100755
--- a/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh
+++ b/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh
@@ -3,15 +3,15 @@
 #
 # Test script for dm-verity keyring functionality
 #
-# This script has two modes depending on kernel configuration:
+# Run each mode on a fresh boot. A sealed ring survives module reloads.
 #
-# 1. keyring_unsealed=1 AND require_signatures=1:
+# 1. Default: keyring_unsealed=1 AND require_signatures=1:
 #    - Upload a test key to the .dm-verity keyring
 #    - Seal the keyring
 #    - Create a dm-verity device with a signed root hash
 #    - Verify signature verification works
 #
-# 2. keyring_unsealed=0 (default) OR require_signatures=0:
+# 2. Pass "sealed" to test the default sealed, empty keyring:
 #    - Verify the keyring is already sealed (if unsealed=0)
 #    - Verify keys cannot be added to a sealed keyring
 #    - Verify the keyring is inactive (not used for verification)
@@ -29,6 +29,7 @@ DATA_DEV=""
 HASH_DEV=""
 DM_NAME="verity-test-$$"
 CLEANUP_DONE=0
+DM_VERITY_LOADED=0
 
 # Module parameters (detected at runtime)
 KEYRING_UNSEALED=""
@@ -89,6 +90,8 @@ cleanup() {
     if [ -n "$WORK_DIR" ] && [ -d "$WORK_DIR" ]; then
         rm -rf "$WORK_DIR"
     fi
+
+    unload_dm_verity_module
 }
 
 trap cleanup EXIT
@@ -102,9 +105,11 @@ find_dm_verity_keyring() {
     # The .dm-verity keyring is not linked to user-accessible keyrings,
     # so we need to find it via /proc/keys
     local serial_hex
-    serial_hex=$(awk '/\.dm-verity/ {print $1}' /proc/keys 2>/dev/null)
+    serial_hex=$(awk '
+        $8 == "keyring" && $9 == ".dm-verity:" && $2 !~ /[RDi]/ { print $1 }
+    ' /proc/keys)
 
-    if [ -z "$serial_hex" ]; then
+    if [[ ! $serial_hex =~ ^[[:xdigit:]]+$ ]]; then
         return 1
     fi
 
@@ -132,7 +137,7 @@ check_requirements() {
     fi
 
     # Check for required tools
-    for cmd in openssl veritysetup keyctl losetup dmsetup dd awk; do
+    for cmd in openssl veritysetup keyctl losetup dmsetup rmmod dd awk; do
         if ! command -v "$cmd" &>/dev/null; then
             die "Required command not found: $cmd"
         fi
@@ -148,23 +153,30 @@ check_requirements() {
     log_info "Using OpenSSL for PKCS#7 signatures"
 }
 
+unload_dm_verity_module() {
+    if [ "$DM_VERITY_LOADED" -eq 0 ]; then
+        return 0
+    fi
+
+    log_info "Unloading dm-verity module..."
+    rmmod dm_verity || die "Failed to unload dm-verity module (may be in use)"
+    DM_VERITY_LOADED=0
+    if keyctl rdescribe -10 &>/dev/null; then
+        die "KEY_SPEC_DM_VERITY_KEYRING still resolves after unload"
+    fi
+}
+
 load_dm_verity_module() {
     local keyring_unsealed="${1:-0}"
     local require_signatures="${2:-0}"
 
+    unload_dm_verity_module
+
     log_info "Loading dm-verity module with keyring_unsealed=$keyring_unsealed require_signatures=$require_signatures"
-
-    # Unload if already loaded
-    if lsmod | grep -q '^dm_verity'; then
-        log_info "Unloading existing dm-verity module..."
-        modprobe -r dm-verity 2>/dev/null || \
-            die "Failed to unload dm-verity module (may be in use)"
-        sleep 1
-    fi
-
-    # Load with specified parameters
-    modprobe dm-verity keyring_unsealed="$keyring_unsealed" require_signatures="$require_signatures" || \
+    modprobe --first-time dm-verity keyring_unsealed="$keyring_unsealed" \
+        require_signatures="$require_signatures" || \
         die "Failed to load dm-verity module"
+    DM_VERITY_LOADED=1
 
     # Wait for keyring to be created (poll with timeout)
     local keyring_id=""
@@ -180,6 +192,7 @@ load_dm_verity_module() {
     fi
 
     log_info "Found .dm-verity keyring: $keyring_id"
+    keyctl rdescribe -10 >/dev/null || die "KEY_SPEC_DM_VERITY_KEYRING not registered"
     echo "$keyring_id" > "$WORK_DIR/keyring_id"
 
     # Read and display module parameters
@@ -191,24 +204,6 @@ load_dm_verity_module() {
     log_info "  require_signatures=$REQUIRE_SIGNATURES"
 }
 
-unload_dm_verity_module() {
-    log_info "Unloading dm-verity module..."
-
-    # Clean up any dm-verity devices first
-    local dm_dev
-    while read -r dm_dev _; do
-        [ -n "$dm_dev" ] || continue
-        log_info "Removing dm-verity device: $dm_dev"
-        dmsetup remove "$dm_dev" 2>/dev/null || true
-    done < <(dmsetup ls --target verity 2>/dev/null)
-
-    if lsmod | grep -q '^dm_verity'; then
-        modprobe -r dm-verity 2>/dev/null || \
-            log_warn "Failed to unload dm-verity module"
-        sleep 1
-    fi
-}
-
 generate_keys() {
     log_info "Generating signing key pair..."
 
@@ -781,17 +776,9 @@ test_keyring_inactive_when_empty() {
     return 0
 }
 
-main() {
+test_provisioning() {
     local rc=0
-
-    log_info "=== dm-verity keyring test ==="
-    log_info ""
-
-    # Create work directory
-    WORK_DIR=$(mktemp -d -t dm-verity-test.XXXXXX)
-    log_info "Work directory: $WORK_DIR"
-
-    check_requirements
+    local old_id
 
     #
     # Test 1: UNSEALED keyring mode (keyring_unsealed=1)
@@ -803,6 +790,10 @@ main() {
     log_info ""
 
     load_dm_verity_module 1 1  # keyring_unsealed=1, require_signatures=1
+    old_id=$(cat "$WORK_DIR/keyring_id")
+    load_dm_verity_module 1 1
+    [ "$(cat "$WORK_DIR/keyring_id")" != "$old_id" ] || die "Unsealed keyring retained"
+    log_pass "Unsealed keyring discarded on unload"
     show_keyring_status
 
     log_info ""
@@ -822,16 +813,11 @@ main() {
         rc=1
     fi
 
-    # Clean up devices before reloading module
-    deactivate_verity_device
-    if [ -n "$DATA_DEV" ] && [[ "$DATA_DEV" == /dev/loop* ]]; then
-        losetup -d "$DATA_DEV" 2>/dev/null || true
-        DATA_DEV=""
-    fi
-    if [ -n "$HASH_DEV" ] && [[ "$HASH_DEV" == /dev/loop* ]]; then
-        losetup -d "$HASH_DEV" 2>/dev/null || true
-        HASH_DEV=""
-    fi
+    return $rc
+}
+
+test_sealed_empty() {
+    local rc=0 keys
 
     #
     # Test 2: SEALED keyring mode (keyring_unsealed=0, default)
@@ -843,6 +829,8 @@ main() {
     log_info ""
 
     load_dm_verity_module 0 0  # keyring_unsealed=0, require_signatures=0
+    keys=$(keyctl rlist -10) || die "Failed to read .dm-verity keyring"
+    [ -z "$keys" ] || die "New .dm-verity keyring is not empty"
     show_keyring_status
 
     log_info ""
@@ -855,6 +843,38 @@ main() {
         rc=1
     fi
 
+    return $rc
+}
+
+main() {
+    local rc=0 old_id keys reloaded
+
+    log_info "=== dm-verity keyring test ==="
+    WORK_DIR=$(mktemp -d -t dm-verity-test.XXXXXX)
+    log_info "Work directory: $WORK_DIR"
+    check_requirements
+
+    if [ -d /sys/module/dm_verity ] || find_dm_verity_keyring >/dev/null; then
+        log_skip "Existing dm-verity module or keyring; need a fresh boot"
+        return 4
+    fi
+
+    case "${1:-}" in
+        "") test_provisioning || rc=1 ;;
+        sealed) test_sealed_empty || rc=1 ;;
+        *) die "Usage: $0 [sealed]" ;;
+    esac
+
+    deactivate_verity_device
+    old_id=$(cat "$WORK_DIR/keyring_id")
+    keys=$(keyctl rlist -10) || die "Failed to read sealed keyring"
+    load_dm_verity_module 1 1
+    [ "$(cat "$WORK_DIR/keyring_id")" = "$old_id" ] || die "Sealed keyring replaced"
+    reloaded=$(keyctl rlist -10) || die "Failed to read reloaded keyring"
+    [ "$reloaded" = "$keys" ] || die "Sealed keyring contents changed"
+    log_pass "Sealed keyring and its contents survived module reload"
+    test_sealed_keyring_rejects_keys || rc=1
+
     #
     # Summary
     #
-- 
2.98.0

