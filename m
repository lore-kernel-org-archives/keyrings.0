Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586295;
	b=rGy3ttHeu0WcDAcnTfxQuF3pTumdOBahFm6zPFwrzCnWBk04IJVX/PigyTvai3CmgI2A
	 l4Ppt86KWBySlT2nz4IDgXGMOn9W84lHBGeQ+LjBDf/6ojVkfPDxWdGH/ODVvok4BYPGq
	 Q/k6UIE0EwjwgRnJQ3eFzWk1hslVUBudoif+i0M2+30c8/r0Pk90ZuttWq9wt8xa0UOKR
	 hOopmzkird4cO2WTDJ8lcRAXeERzBRk90g5vg7Iv+58GO9oNHhFqNEmRel+70kdQL7u0l
	 QgrfbjKi61tgQ5P8wFhRl7gD2M4oG+dph9ZcEKvRK4bPIiYQFYxPqK5qRo2GSRZwPQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586295;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ckA8zivl3ipfe5GtiHKpuyEFxFjLBlVFf0ujlqJmTQs=;
	b=AYy2Z4duH3gZJa/D/TvJ8QZ/0+nHZmzojdI4VoDZexLHbwPPDRTma53SGoqg5YT0WuHF
	 GxN8+om36kLBLmupusihGNiLEfSH7Qo+bWfO47AOyi6K8XavVe79B7Pe3UCAa1bmK8Sfk
	 Xmpd8VRlWacmKB5hP4BJuHXctpp9lOL2soEkMFNHwqEQ0gJtwjZvIzsydmUNLbtieNRnp
	 zUPGa7GyaFEOqgk0SMzrsbBIzPgrnd1kus0GGTDwI1wEoUKZF6Y76ZDDRm8rxflirTOCr
	 d8EMV46dbTftnqu7IA+da9DmyN+k7Z68NPRrFjXJ0LcR739pHBbZtUZdaDJdagy1Zfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5i41Eqc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931BE606A32D;
	Fri, 18 Dec 2026 09:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5i41Eqc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6DBC1F00AE7;
	Fri, 18 Dec 2026 09:31:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586294;
	bh=ckA8zivl3ipfe5GtiHKpuyEFxFjLBlVFf0ujlqJmTQs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=l5i41EqcUMq6Kjp/QHj6M8rS0rWHEhMAEqNoTkMZu4wulvev/N8dU6gQvTeEjdnJo
	 FIBJ742XLxyakd1wn+mikmUNh0auzebT2qjpX527HC0t9rjQQrYq9a+gU5MteXb+RQ
	 +Slv0bHq04wTt0tFNowlDdWx10KWYxFwqsOLvosKbwUNOeSOwB/b3Ui+huXJgq0j3B
	 POlGm7BqUTPvjX5XMEpdtQ8sPToSqhhTvFBnxJX9t7PAWwJvFl/tiDz/CcjqmF02wz
	 QgVHPYgB8dtNFwQZJB8vXK3osvMIwRpLZuT3X4LwaK0WdXaWGQ0d6mKkHMvFYYDpVa
	 VANN30ShSfjeQ==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 10:30:41 +0100
Subject: [PATCH v10 06/11] nvme-common: Separate out keytype 'psk'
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
Message-Id: <20261218-dhchap-keyring-v4-v10-6-12bb3090bc9a@kernel.org>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797586262; l=14285;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=kaqNlxpWQE+F6WU4vlBcg6WOBz4DQhgbEQUO+2Fl+nA=;
 b=qPwT/qoiEmPXtiIQUPfaOZUiP+pI+248KEaZ+/rrNDwRQ/I3i5RLnafs1Vd5QWNTjRlo6zeM0
 g2GPwvFi81KB8teppBhEVRqj8PuPplYfMGfgqW8IYf3acFO6aoYd4UR
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

With the upcoming keystore rework each key will hold a
reference on the associated keytype, so we cannot have the
keyring and the keytype definitions in the same file.
So separate out keytype 'psk' to avoid circular dependencies.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 MAINTAINERS                       |   1 +
 drivers/nvme/common/Kconfig       |   5 ++
 drivers/nvme/common/Makefile      |   2 +
 drivers/nvme/common/keyring.c     | 131 +++++++-------------------------------
 drivers/nvme/common/keytype-psk.c | 126 ++++++++++++++++++++++++++++++++++++
 drivers/nvme/target/Kconfig       |   1 -
 include/linux/nvme-keyring.h      |  22 +++++--
 7 files changed, 173 insertions(+), 115 deletions(-)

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
index f1639db65fd38abde01832a7404cbc48cf49a93e..069d996ff7491a11a8763842610d4c968eb6d1a6 100644
--- a/drivers/nvme/common/Kconfig
+++ b/drivers/nvme/common/Kconfig
@@ -3,6 +3,11 @@
 config NVME_KEYRING
        tristate
        select KEYS
+       select NVME_KEYTYPE_PSK if NVME_TCP_TLS || NVME_TARGET_TCP_TLS
+
+config NVME_KEYTYPE_PSK
+       tristate
+       select KEYS
 
 config NVME_AUTH
 	tristate
diff --git a/drivers/nvme/common/Makefile b/drivers/nvme/common/Makefile
index fd9d01a609463cb1451d2fe3403bf421f7962550..60369d25a217032492169f5a1eff0be45baca7a3 100644
--- a/drivers/nvme/common/Makefile
+++ b/drivers/nvme/common/Makefile
@@ -3,9 +3,11 @@
 ccflags-y			+= -I$(src)
 
 obj-$(CONFIG_NVME_AUTH)		+= nvme-auth.o
+obj-$(CONFIG_NVME_KEYTYPE_PSK)	+= nvme-keytype-psk.o
 obj-$(CONFIG_NVME_KEYRING)	+= nvme-keyring.o
 
 nvme-auth-y			+= auth.o
+nvme-keytype-psk-y		+= keytype-psk.o
 nvme-keyring-y			+= keyring.o
 
 obj-$(CONFIG_NVME_AUTH_KUNIT_TEST) += tests/auth_kunit.o
diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index b546f7c91f239ef5cc5c45d265385258c526b36e..b140b73873d6738cc2ab00a39e7f9fdd1c506af9 100644
--- a/drivers/nvme/common/keyring.c
+++ b/drivers/nvme/common/keyring.c
@@ -18,104 +18,6 @@ key_serial_t nvme_keyring_id(void)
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
-	int ret = -ENOKEY;
-
-	if (IS_ERR_OR_NULL(key))
-		return -ENOKEY;
-	down_read(&key->sem);
-	if (key_is_positive(key))
-		ret = key_validate(key);
-	/*
-	 * Map EKEYEXPIRED to ENOKEY so as not
-	 * to break TLS rekeying.
-	 */
-	if (ret == -EKEYEXPIRED)
-		ret = -ENOKEY;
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
@@ -136,6 +38,8 @@ struct key *nvme_tls_psk_refresh(struct key *keyring,
 		const char *hostnqn, const char *subnqn, u8 hmac_id,
 		u8 *data, size_t data_len, const char *digest)
 {
+	struct key *key = ERR_PTR(-ENOKEY);
+#if IS_ENABLED(CONFIG_NVME_KEYTYPE_PSK)
 	key_perm_t keyperm =
 		KEY_POS_SEARCH | KEY_POS_VIEW | KEY_POS_READ |
 		KEY_POS_WRITE | KEY_POS_LINK | KEY_POS_SETATTR |
@@ -143,7 +47,6 @@ struct key *nvme_tls_psk_refresh(struct key *keyring,
 	char *identity;
 	key_ref_t keyref;
 	key_serial_t keyring_id;
-	struct key *key;
 
 	if (!hostnqn || !subnqn || !data || !data_len)
 		return ERR_PTR(-EINVAL);
@@ -176,10 +79,12 @@ struct key *nvme_tls_psk_refresh(struct key *keyring,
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
@@ -217,16 +122,31 @@ static struct nvme_tls_psk_priority_list {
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
@@ -241,6 +161,7 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
 			return tls_key_id;
 		}
 	}
+#endif
 	return 0;
 }
 EXPORT_SYMBOL_GPL(nvme_tls_psk_default);
@@ -263,8 +184,6 @@ EXPORT_SYMBOL_GPL(nvme_keyring_validate);
 
 static int __init nvme_keyring_init(void)
 {
-	int err;
-
 	nvme_keyring = keyring_alloc(".nvme",
 				     GLOBAL_ROOT_UID, GLOBAL_ROOT_GID,
 				     current_cred(),
@@ -274,17 +193,11 @@ static int __init nvme_keyring_init(void)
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
diff --git a/drivers/nvme/common/keytype-psk.c b/drivers/nvme/common/keytype-psk.c
new file mode 100644
index 0000000000000000000000000000000000000000..14b5bcdbe1c1573a0938f5d0ebe203d8d2de58b5
--- /dev/null
+++ b/drivers/nvme/common/keytype-psk.c
@@ -0,0 +1,126 @@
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
+	int ret = -ENOKEY;
+
+	if (IS_ERR_OR_NULL(key))
+		return ret;
+	down_read(&key->sem);
+	if (key_is_positive(key))
+		ret = key_validate(key);
+	/*
+	 * Map EKEYEXPIRED to ENOKEY so as not
+	 * to break TLS rekeying.
+	 */
+	if (ret == -EKEYEXPIRED)
+		ret = -ENOKEY;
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
diff --git a/drivers/nvme/target/Kconfig b/drivers/nvme/target/Kconfig
index 69bde270115e29bc8c89f4f58791190932dbe852..700e87d9e610e2532a871ad8af90573a1931c30b 100644
--- a/drivers/nvme/target/Kconfig
+++ b/drivers/nvme/target/Kconfig
@@ -5,7 +5,6 @@ config NVME_TARGET
 	depends on BLOCK
 	select CONFIGFS_FS
 	select NVME_KEYRING if NVME_TARGET_TCP_TLS
-	select KEYS if NVME_TARGET_TCP_TLS
 	select SGL_ALLOC
 	help
 	  This enabled target side support for the NVMe protocol, that is
diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
index 8032beccbe6fc703572a12cc8e00cd949715a3ec..335526b4b53f88225f93b668a6a65fb3264f720f 100644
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
 int nvme_keyring_validate(struct key *keyring);
 #else
 static inline struct key *nvme_tls_psk_refresh(struct key *keyring,
@@ -35,10 +51,6 @@ static inline key_serial_t nvme_keyring_id(void)
 {
 	return 0;
 }
-static inline int nvme_tls_psk_validate_key(struct key *key)
-{
-	return -EKEYREJECTED;
-}
 static inline int nvme_keyring_validate(struct key *keyring)
 {
 	return -EKEYREJECTED;

-- 
2.51.0

