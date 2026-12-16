Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422682;
	b=GFj8z4uS+c/Vyhl0SMUgEfPnU5OettfbWsi3kK+TLcZDEXcoV/PCdOU8UUrsA+ICAzNB
	 NgIz2vlSUh+R9uFwIPNYpCon47bS/25SI8qF3MqJKDB2y+kXg0W++wxYjdGblmFcVrHOn
	 Z2V5FWXF0/uj5Hr9E2UODcByzTeN0qDizfDTCvcW3F1bL0K5rvZyfR2uW2jTZLcGvftpw
	 bY/+AdH3UDxrSLDcwIo2/g8b0+cztJ1y0zI0jWyFAd0SRawJBDjeR9muuZtk+RV7gLRU4
	 7+XgJDa4+nztRtW69igLQNdrOX6Pwh9c5QfeBJSJx5VFtfFxFFxjnB9qO1WuYnFmfJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422682;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=W/xcPNlj7FyopDjgeBy3hVXidCfNso6xG+qjUYXxZLc=;
	b=aZAJVSmznZTmVd5Oi6pDUa+Mec2fxg98GjBnyznDD4TJ6Wbvi7a7fs+Bf/wvWrBoRodQ
	 KOvhknkWNcENfTPY9DCeuYBq1RMK6jxNtgY+2BPG/b9eXtlviNHNA/KqIqmDF3ElXhDzT
	 4PCO5Bjs8b9QpKrXi2ngis2mDgU2rFdWZaFyJE5WS5OjvXWjLNkDjNkOkvTVxkAz37s1G
	 N8nLjA0Dg3Gqe+V9UyiSx1q39S3Wv1LTpGAcb+vulhFlUU0gsJC5F1YgSBL8AxgBvS+RR
	 9aeoYZrD54B4J3lcwGjVNJ9vx640SkrU/zrvA8LFvIKcxrf/HtIxSdX1ipnAfCAq4ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHEWAMnb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B95606A32E;
	Wed, 16 Dec 2026 12:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHEWAMnb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613BC1F00936;
	Wed, 16 Dec 2026 12:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422682;
	bh=W/xcPNlj7FyopDjgeBy3hVXidCfNso6xG+qjUYXxZLc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dHEWAMnbS3lVpD6NXCVMqQ19RaEKFegzIDFOacYTH8ihEVgh4iotW47sSnkHzQjry
	 WLjYmcfCe9VCYfdDvxRWf1xT1/EOET+naB3C4XQMx3jZWdlidI+jM/fW9WvdM/Bgu8
	 N9YIdLfVv7G9tS5JRNedhWl8Cnnt0Mq3P8v+HtseAdP5nNq8Ty7NEd2mmxGzKQAN92
	 Lbd2D4i8rZwk6aBxz4O6VRLjuPynpZ6k68JDp3BZ+R1qJEHXMBSnO/1bD51VOQUwvf
	 a68c7qZK8mtnRjaBhIOrXx4EmVELDdOBQYARENkFEMyCsTkP84EK6ZkCEqZiVqEboP
	 UXRffGy1wjsrg==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 13:04:06 +0100
Subject: [PATCH v9 06/11] nvme-common: Separate out keytype 'psk'
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-dhchap-keyring-v4-v9-6-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>, 
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>, 
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org, 
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422652; l=14481;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=hmcFs8HbOJsEWf6BIxzfo2fjmHIt/MPQHT9l8eLgtDM=;
 b=29tkT1+0QmVnTJ993ayscyXahx6OPGAAjLvagySCdgdSL2OD3ednOtmNyK9tC+7uChmNm0xAG
 PDATKAgdZbODA68nbZX1Sc/yjBVkWWlj6G4KjJXp4l6X+PZj2HVNdTZ
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

With the upcoming keystore rework each key will hold a
reference on the associated keytype, so we cannot have the
keyring and the keytype definitions in the same file.
So separate out keytype 'psk' to avoid circular dependencies.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 MAINTAINERS                       |   1 +
 drivers/nvme/common/Kconfig       |   6 ++
 drivers/nvme/common/Makefile      |   2 +
 drivers/nvme/common/keyring.c     | 124 +++++++-------------------------------
 drivers/nvme/common/keytype_psk.c | 122 +++++++++++++++++++++++++++++++++++++
 drivers/nvme/host/Kconfig         |   2 +-
 drivers/nvme/target/Kconfig       |   3 +-
 include/linux/nvme-keyring.h      |  22 +++++--
 8 files changed, 172 insertions(+), 110 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065de00c29cc02de16c38eac58ac5a1..5a329c4d10c4247f24542b468d6411d976486515 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20051,6 +20051,7 @@ NVM EXPRESS FABRICS AUTHENTICATION
 M:	Hannes Reinecke <hare@suse.de>
 L:	linux-nvme@lists.infradead.org
 S:	Supported
+F:	drivers/nvme/common/keytype-psk.c
 F:	drivers/nvme/host/auth.c
 F:	drivers/nvme/target/auth.c
 F:	drivers/nvme/target/fabrics-cmd-auth.c
diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
index f1639db65fd38abde01832a7404cbc48cf49a93e..6c93ecd984ba47dfb7b57cd2d0d4fc8f4062a2f6 100644
--- a/drivers/nvme/common/Kconfig
+++ b/drivers/nvme/common/Kconfig
@@ -4,6 +4,12 @@ config NVME_KEYRING
        tristate
        select KEYS
 
+config NVME_KEYTYPE_PSK
+       tristate
+       select KEYS
+       select CRC32
+       select NVME_KEYRING
+
 config NVME_AUTH
 	tristate
 	select CRYPTO
diff --git a/drivers/nvme/common/Makefile b/drivers/nvme/common/Makefile
index fd9d01a609463cb1451d2fe3403bf421f7962550..fbb1df8293cbb57af8a2c8af7ff7822de99bba84 100644
--- a/drivers/nvme/common/Makefile
+++ b/drivers/nvme/common/Makefile
@@ -3,9 +3,11 @@
 ccflags-y			+= -I$(src)
 
 obj-$(CONFIG_NVME_AUTH)		+= nvme-auth.o
+obj-$(CONFIG_NVME_KEYTYPE_PSK)	+= nvme-keytype-psk.o
 obj-$(CONFIG_NVME_KEYRING)	+= nvme-keyring.o
 
 nvme-auth-y			+= auth.o
+nvme-keytype-psk-y		+= keytype_psk.o
 nvme-keyring-y			+= keyring.o
 
 obj-$(CONFIG_NVME_AUTH_KUNIT_TEST) += tests/auth_kunit.o
diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index 4a176e5f91a9d7257475c3d16f037ad9a8c162ae..2404515bde3cd0816251c3dab54e5f0313070704 100644
--- a/drivers/nvme/common/keyring.c
+++ b/drivers/nvme/common/keyring.c
@@ -19,97 +19,6 @@ key_serial_t nvme_keyring_id(void)
 }
 EXPORT_SYMBOL_GPL(nvme_keyring_id);
 
-static bool nvme_tls_psk_match(const struct key *key,
-			       const struct key_match_data *match_data)
-{
-	const char *match_id;
-	size_t match_len;
-
-	if (!key->description) {
-		pr_debug("%s: no key description\n", __func__);
-		return false;
-	}
-	if (!match_data->raw_data) {
-		pr_debug("%s: no match data\n", __func__);
-		return false;
-	}
-	match_id = match_data->raw_data;
-	match_len = strlen(match_id);
-	pr_debug("%s: match '%s' '%s' len %zd\n",
-		 __func__, match_id, key->description, match_len);
-	return !memcmp(key->description, match_id, match_len);
-}
-
-static int nvme_tls_psk_match_preparse(struct key_match_data *match_data)
-{
-	match_data->lookup_type = KEYRING_SEARCH_LOOKUP_ITERATE;
-	match_data->cmp = nvme_tls_psk_match;
-	return 0;
-}
-
-static struct key_type nvme_tls_psk_key_type = {
-	.name           = "psk",
-	.flags          = KEY_TYPE_NET_DOMAIN,
-	.preparse       = user_preparse,
-	.free_preparse  = user_free_preparse,
-	.match_preparse = nvme_tls_psk_match_preparse,
-	.instantiate    = generic_key_instantiate,
-	.revoke         = user_revoke,
-	.destroy        = user_destroy,
-	.describe       = user_describe,
-	.read           = user_read,
-};
-
-static struct key *nvme_tls_psk_lookup(struct key *keyring,
-		const char *hostnqn, const char *subnqn,
-		u8 hmac, u8 psk_ver, bool generated)
-{
-	char *identity;
-	size_t identity_len = (NVMF_NQN_SIZE) * 2 + 11;
-	key_ref_t keyref;
-	key_serial_t keyring_id;
-
-	identity = kzalloc(identity_len, GFP_KERNEL);
-	if (!identity)
-		return ERR_PTR(-ENOMEM);
-
-	snprintf(identity, identity_len, "NVMe%u%c%02u %s %s",
-		 psk_ver, generated ? 'G' : 'R', hmac, hostnqn, subnqn);
-
-	if (!keyring)
-		keyring = nvme_keyring;
-	keyring_id = key_serial(keyring);
-	pr_debug("keyring %x lookup tls psk '%s'\n",
-		 keyring_id, identity);
-	keyref = keyring_search(make_key_ref(keyring, true),
-				&nvme_tls_psk_key_type,
-				identity, false);
-	if (IS_ERR(keyref)) {
-		pr_debug("lookup tls psk '%s' failed, error %ld\n",
-			 identity, PTR_ERR(keyref));
-		kfree(identity);
-		return ERR_PTR(-ENOKEY);
-	}
-	kfree(identity);
-
-	return key_ref_to_ptr(keyref);
-}
-
-int nvme_tls_psk_validate_key(struct key *key)
-{
-	int ret;
-
-	if (IS_ERR_OR_NULL(key))
-		return -ENOKEY;
-	down_read(&key->sem);
-	ret = key_validate(key);
-	if (!ret && key->type != &nvme_tls_psk_key_type)
-		ret = -EKEYREJECTED;
-	up_read(&key->sem);
-	return ret;
-}
-EXPORT_SYMBOL_GPL(nvme_tls_psk_validate_key);
-
 /**
  * nvme_tls_psk_refresh - Refresh TLS PSK
  * @keyring: Keyring holding the TLS PSK
@@ -130,6 +39,8 @@ struct key *nvme_tls_psk_refresh(struct key *keyring,
 		const char *hostnqn, const char *subnqn, u8 hmac_id,
 		u8 *data, size_t data_len, const char *digest)
 {
+	struct key *key = ERR_PTR(-ENOKEY);
+#if IS_ENABLED(CONFIG_NVME_KEYTYPE_PSK)
 	key_perm_t keyperm =
 		KEY_POS_SEARCH | KEY_POS_VIEW | KEY_POS_READ |
 		KEY_POS_WRITE | KEY_POS_LINK | KEY_POS_SETATTR |
@@ -137,7 +48,6 @@ struct key *nvme_tls_psk_refresh(struct key *keyring,
 	char *identity;
 	key_ref_t keyref;
 	key_serial_t keyring_id;
-	struct key *key;
 
 	if (!hostnqn || !subnqn || !data || !data_len)
 		return ERR_PTR(-EINVAL);
@@ -170,10 +80,12 @@ struct key *nvme_tls_psk_refresh(struct key *keyring,
 	 */
 	key = key_ref_to_ptr(keyref);
 	key_set_timeout(key, 3600);
+#endif
 	return key;
 }
 EXPORT_SYMBOL_GPL(nvme_tls_psk_refresh);
 
+#if IS_ENABLED(CONFIG_NVME_KEYTYPE_PSK)
 /*
  * NVMe PSK priority list
  *
@@ -211,16 +123,31 @@ static struct nvme_tls_psk_priority_list {
 	  .psk_ver = 0,
 	  .cipher = NVME_TCP_TLS_CIPHER_SHA256, },
 };
+#endif
 
 /*
- * nvme_tls_psk_default - Return the preferred PSK to use for TLS ClientHello
+ * nvme_tls_psk_default - Select the preferred PSK to use for TLS ClientHello
+ * @keyring: Keyring to use for key lookup
+ * @hostnqn: Host NQN of the NVME TLS connection
+ * @subnqn: Subsystem NQN of the NVME TLS connection
+ *
+ * Looks up the preferred PSK in keyring @keyring for the @hostnqn and @subnqn
+ * combination to be used for the TLC ClientHello.
+ * The preferred PSK is the first matching PSK from the nvme_tls_psk_prio
+ * array.
+ *
+ * Returns: the key serial number of the preferred PSK or 0 if no matchine
+ * PSK was found.
  */
 key_serial_t nvme_tls_psk_default(struct key *keyring,
-		      const char *hostnqn, const char *subnqn)
+		const char *hostnqn, const char *subnqn)
 {
+#if IS_ENABLED(CONFIG_NVME_KEYTYPE_PSK)
 	struct key *tls_key;
 	key_serial_t tls_key_id;
 	int prio;
+	if (!keyring)
+		keyring = nvme_keyring;
 
 	for (prio = 0; prio < ARRAY_SIZE(nvme_tls_psk_prio); prio++) {
 		bool generated = nvme_tls_psk_prio[prio].generated;
@@ -235,14 +162,13 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
 			return tls_key_id;
 		}
 	}
+#endif
 	return 0;
 }
 EXPORT_SYMBOL_GPL(nvme_tls_psk_default);
 
 static int __init nvme_keyring_init(void)
 {
-	int err;
-
 	nvme_keyring = keyring_alloc(".nvme",
 				     GLOBAL_ROOT_UID, GLOBAL_ROOT_GID,
 				     current_cred(),
@@ -252,17 +178,11 @@ static int __init nvme_keyring_init(void)
 	if (IS_ERR(nvme_keyring))
 		return PTR_ERR(nvme_keyring);
 
-	err = register_key_type(&nvme_tls_psk_key_type);
-	if (err) {
-		key_put(nvme_keyring);
-		return err;
-	}
 	return 0;
 }
 
 static void __exit nvme_keyring_exit(void)
 {
-	unregister_key_type(&nvme_tls_psk_key_type);
 	key_revoke(nvme_keyring);
 	key_put(nvme_keyring);
 }
diff --git a/drivers/nvme/common/keytype_psk.c b/drivers/nvme/common/keytype_psk.c
new file mode 100644
index 0000000000000000000000000000000000000000..b6edad06674135fd90aaf102c925ce47332ed83b
--- /dev/null
+++ b/drivers/nvme/common/keytype_psk.c
@@ -0,0 +1,122 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2023 Hannes Reinecke, SUSE Labs
+ */
+
+#include <linux/module.h>
+#include <linux/key-type.h>
+#include <keys/user-type.h>
+#include <linux/nvme.h>
+#include <linux/nvme-keyring.h>
+
+static bool nvme_tls_psk_match(const struct key *key,
+		const struct key_match_data *match_data)
+{
+	const char *match_id;
+	size_t match_len;
+
+	if (!key->description) {
+		pr_debug("%s: no key description\n", __func__);
+		return false;
+	}
+	if (!match_data->raw_data) {
+		pr_debug("%s: no match data\n", __func__);
+		return false;
+	}
+	match_id = match_data->raw_data;
+	match_len = strlen(match_id);
+	pr_debug("%s: match '%s' '%s' len %zd\n",
+		 __func__, match_id, key->description, match_len);
+	return !memcmp(key->description, match_id, match_len);
+}
+
+static int nvme_tls_psk_match_preparse(struct key_match_data *match_data)
+{
+	match_data->lookup_type = KEYRING_SEARCH_LOOKUP_ITERATE;
+	match_data->cmp = nvme_tls_psk_match;
+	return 0;
+}
+
+static struct key_type nvme_tls_psk_key_type = {
+	.name           = "psk",
+	.flags          = KEY_TYPE_NET_DOMAIN,
+	.preparse       = user_preparse,
+	.free_preparse  = user_free_preparse,
+	.match_preparse = nvme_tls_psk_match_preparse,
+	.instantiate    = generic_key_instantiate,
+	.revoke         = user_revoke,
+	.destroy        = user_destroy,
+	.describe       = user_describe,
+	.read           = user_read,
+};
+
+struct key *nvme_tls_psk_lookup(struct key *keyring,
+		const char *hostnqn, const char *subnqn,
+		u8 hmac, u8 psk_ver, bool generated)
+{
+	char *identity;
+	size_t identity_len = (NVMF_NQN_SIZE) * 2 + 11;
+	key_ref_t keyref;
+	key_serial_t keyring_id;
+
+	if (!keyring)
+		return ERR_PTR(-EINVAL);
+
+	identity = kzalloc(identity_len, GFP_KERNEL);
+	if (!identity)
+		return ERR_PTR(-ENOMEM);
+
+	snprintf(identity, identity_len, "NVMe%u%c%02u %s %s",
+		 psk_ver, generated ? 'G' : 'R', hmac, hostnqn, subnqn);
+
+	keyring_id = key_serial(keyring);
+	pr_debug("keyring %x lookup tls psk '%s'\n",
+		 keyring_id, identity);
+	keyref = keyring_search(make_key_ref(keyring, true),
+				&nvme_tls_psk_key_type,
+				identity, false);
+	if (IS_ERR(keyref)) {
+		pr_debug("lookup tls psk '%s' failed, error %ld\n",
+			 identity, PTR_ERR(keyref));
+		kfree(identity);
+		return ERR_PTR(-ENOKEY);
+	}
+	kfree(identity);
+
+	return key_ref_to_ptr(keyref);
+}
+EXPORT_SYMBOL_GPL(nvme_tls_psk_lookup);
+
+int nvme_tls_psk_validate_key(struct key *key)
+{
+	int ret;
+
+	if (IS_ERR_OR_NULL(key))
+		return -ENOKEY;
+	down_read(&key->sem);
+	if (key_is_negative(key))
+		ret = -EKEYEXPIRED;
+	if (!ret)
+		ret = key_validate(key);
+	if (!ret && key->type != &nvme_tls_psk_key_type)
+		ret = -EKEYREJECTED;
+	up_read(&key->sem);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(nvme_tls_psk_validate_key);
+
+static int __init nvme_keytype_psk_init(void)
+{
+	return register_key_type(&nvme_tls_psk_key_type);
+}
+
+static void __exit nvme_keytype_psk_exit(void)
+{
+	unregister_key_type(&nvme_tls_psk_key_type);
+}
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Hannes Reinecke <hare@suse.de>");
+MODULE_DESCRIPTION("NVMe TLS PSK keytype implementation");
+module_init(nvme_keytype_psk_init);
+module_exit(nvme_keytype_psk_exit);
diff --git a/drivers/nvme/host/Kconfig b/drivers/nvme/host/Kconfig
index 31974c7dd20c9174961eac91e3823e939d325daa..8f726d224f77d96406616c3dfd7e73cd5c306565 100644
--- a/drivers/nvme/host/Kconfig
+++ b/drivers/nvme/host/Kconfig
@@ -46,7 +46,7 @@ config NVME_HWMON
 
 config NVME_FABRICS
 	select NVME_CORE
-	select NVME_KEYRING if NVME_TCP_TLS
+	select NVME_KEYTYPE_PSK if NVME_TCP_TLS
 	tristate
 
 config NVME_RDMA
diff --git a/drivers/nvme/target/Kconfig b/drivers/nvme/target/Kconfig
index 69bde270115e29bc8c89f4f58791190932dbe852..c0cb0dbc4ff4700fec1bc98e1c8f13256ac7b433 100644
--- a/drivers/nvme/target/Kconfig
+++ b/drivers/nvme/target/Kconfig
@@ -4,8 +4,7 @@ config NVME_TARGET
 	tristate "NVMe Target support"
 	depends on BLOCK
 	select CONFIGFS_FS
-	select NVME_KEYRING if NVME_TARGET_TCP_TLS
-	select KEYS if NVME_TARGET_TCP_TLS
+	select NVME_KEYTYPE_PSK if NVME_TARGET_TCP_TLS
 	select SGL_ALLOC
 	help
 	  This enabled target side support for the NVMe protocol, that is
diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
index 7064639b46969411c7b5fc9d1afec594d3adf31c..17ed489778af4c6f045cc24e0cb82a0845626d15 100644
--- a/include/linux/nvme-keyring.h
+++ b/include/linux/nvme-keyring.h
@@ -8,6 +8,23 @@
 
 #include <linux/key.h>
 
+#if IS_ENABLED(CONFIG_NVME_KEYTYPE_PSK)
+struct key *nvme_tls_psk_lookup(struct key *keyring,
+		const char *hostnqn, const char *subnqn,
+		u8 hmac, u8 psk_ver, bool generated);
+int nvme_tls_psk_validate_key(struct key *key);
+#else
+static inline struct key *nvme_tls_psk_lookup(struct key *keyring,
+		const char *hostnqn, const char *subnqn,
+		u8 hmac, u8 psk_ver, bool generated)
+{
+	return ERR_PTR(-ENOKEY);
+}
+static inline int nvme_tls_psk_validate_key(struct key *key)
+{
+	return -EKEYREJECTED;
+}
+#endif
 #if IS_ENABLED(CONFIG_NVME_KEYRING)
 
 struct key *nvme_tls_psk_refresh(struct key *keyring,
@@ -17,7 +34,6 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
 		const char *hostnqn, const char *subnqn);
 
 key_serial_t nvme_keyring_id(void);
-int nvme_tls_psk_validate_key(struct key *key);
 #else
 static inline struct key *nvme_tls_psk_refresh(struct key *keyring,
 		const char *hostnqn, char *subnqn, u8 hmac_id,
@@ -34,9 +50,5 @@ static inline key_serial_t nvme_keyring_id(void)
 {
 	return 0;
 }
-static inline int nvme_tls_psk_validate_key(struct key *key)
-{
-	return -EKEYREJECTED;
-}
 #endif /* !CONFIG_NVME_KEYRING */
 #endif /* _NVME_KEYRING_H */

-- 
2.51.0

